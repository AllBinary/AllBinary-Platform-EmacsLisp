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

(defclass MultipartRequestParamForwardTag (CustomTagSupport)
  ((f_page :initform nil)
   (f_command :initform nil)
   (f_paramVector :initform nil)))

(defun MultipartRequestParamForwardTag.jnew_0 ()
  (let ((this (make-instance 'MultipartRequestParamForwardTag)))
    (MultipartRequestParamForwardTag.jinit_0 this)
    this))

(defun MultipartRequestParamForwardTag.jinit_0 (this)
  (JR.superInit "CustomTagSupport" 0 this)
    
    
    
  this)

    
(unless (fboundp 'jm_setPage_1) (cl-defgeneric jm_setPage_1 (this p1)))
(cl-defmethod jm_setPage_1 ((this MultipartRequestParamForwardTag) l_page)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_page) l_page))))

    
(unless (fboundp 'jm_setCommand_1) (cl-defgeneric jm_setCommand_1 (this p1)))
(cl-defmethod jm_setCommand_1 ((this MultipartRequestParamForwardTag) l_command)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_command) l_command))))

    
(unless (fboundp 'jm_setParamVector_1) (cl-defgeneric jm_setParamVector_1 (this p1)))
(cl-defmethod jm_setParamVector_1 ((this MultipartRequestParamForwardTag) l_paramVector)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paramVector) l_paramVector))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this MultipartRequestParamForwardTag))
  (let (l_parentTag l_hashMap l_multipartRequestParamForwardHelper)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_parentTag (jm_getParent_0 this))
            (jm_isValid_2 (ParentInventoryTagHelper.jm_getInstance_0) this l_parentTag)
            (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_hashMap (AbTagData.jstatic_PARENT) l_parentTag)
            (setf l_multipartRequestParamForwardHelper (MultipartRequestParamForwardHelper.jnew_5 l_parentTag (JR.lexicalField this 'f_page) (JR.lexicalField this 'f_command) (JR.lexicalField this 'f_paramVector) (JR.lexicalField this 'f_pageContext)))
            (jm_forward_0 l_multipartRequestParamForwardHelper)
            (cl-return-from jreturn (Tag.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (Tag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (Tag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "MultipartRequestParamForwardTag" "CustomTagSupport")


(JR.classPackage "MultipartRequestParamForwardTag" "admin.tags")

