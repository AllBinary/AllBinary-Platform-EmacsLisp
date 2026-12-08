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

(defclass UserTag (TableTag)
  ((f_role :initform nil)
   (f_enable :initform nil)))

    
(defun UserTag.jnew_0 ()
  (let ((this (make-instance 'UserTag)))
    (UserTag.jinit_0 this)
    this))

(defun UserTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
    
    
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (UserHelperFactory.jnew_0))
        (jm_setTagRequestHelperFactory_1 this (UserHelperFactory.jnew_0))))
  this)

    
(unless (fboundp 'jm_setRole_1) (cl-defgeneric jm_setRole_1 (this p1)))
(cl-defmethod jm_setRole_1 ((this UserTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_role) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (UserRoleData.jstatic_NAME) (JR.lexicalField this 'f_role)))))

    
(unless (fboundp 'jm_setEnable_1) (cl-defgeneric jm_setEnable_1 (this p1)))
(cl-defmethod jm_setEnable_1 ((this UserTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_enable) l_value)
        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE) (JR.lexicalField this 'f_enable)))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this UserTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isEnabled_0 this)
                (progn
                (cl-return-from jreturn (JR.superCall (quote TableTag) (function jm_doStartTag_0) this))))
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "UserTag" "TableTag")


(JR.classPackage "UserTag" "admin.tags")

