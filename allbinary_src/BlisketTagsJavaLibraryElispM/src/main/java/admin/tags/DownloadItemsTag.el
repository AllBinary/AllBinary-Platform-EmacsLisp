;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package admin.tags

(defclass DownloadItemsTag (TableTag)
  ())

    
(defun DownloadItemsTag.jnew_0 ()
  (let ((this (make-instance 'DownloadItemsTag)))
    (DownloadItemsTag.jinit_0 this)
    this))

(defun DownloadItemsTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (DownloadItemsHelperFactory.jnew_0))
        (jm_setTagRequestHelperFactory_1 this (DownloadItemsRequestHelperFactory.jnew_0))))
  this)

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this DownloadItemsTag))
  (let (l_parentTag)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isEnabled_0 this)
                (progn
                (if (not (null (jm_getCommand_0 this)))
                    (progn
                    (if (and (and (and (/= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_BACKUP)) 0) (/= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_RESTORE)) 0)) (/= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE)) 0)) (/= (jm_compareTo_1 (jm_getCommand_0 this) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP)) 0))
                        (progn
                        (setf l_parentTag (jm_getParent_0 this))
                        (jm_isValid_2 (ParentInventoryTagHelper.jm_getInstance_0) this l_parentTag)
                        (jm_put_2 (jm_getPropertiesHashMap_0 this) (AbTagData.jstatic_PARENT) l_parentTag)))
                    (cl-return-from jreturn (JR.superCall (quote TableTag) (function jm_doStartTag_0) this))))))
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "DownloadItemsTag" "TableTag")


(JR.classPackage "DownloadItemsTag" "admin.tags")

