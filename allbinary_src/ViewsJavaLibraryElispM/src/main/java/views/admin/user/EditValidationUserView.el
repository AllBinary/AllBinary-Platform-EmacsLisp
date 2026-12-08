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
;;;; package views.admin.user

(defclass EditValidationUserView (UserView)
  ((f_logUtil :initform nil)
   (f_userName :initform nil)))

(JR.registerInterfaces (quote EditValidationUserView) (quote (ValidationComponentInterface )))

    
(defun EditValidationUserView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'EditValidationUserView)))
    (EditValidationUserView.jinit_1 this l_transformInfoInterface)
    this))

(defun EditValidationUserView.jinit_1 (this l_transformInfoInterface)
  (let (l_httpServletRequest l_hashMap)
    (cl-block jreturn
        (progn (JR.superInit "UserView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf l_httpServletRequest (jm_getRequest_0 (jm_getPageContext_0 this)))
        (setf l_hashMap (jm_toHashMap_0 (RequestParams.jnew_1 l_httpServletRequest)))
        (setf (JR.lexicalField this 'f_userName) (jm_get_0 (UserName.jnew_1 l_hashMap)))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this EditValidationUserView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (jm_isValid_1 (UserName.jm_getInstance_0) (JR.lexicalField this 'f_userName)) t)
                (progn
                (setf (JR.lexicalField this 'f_user) (jm_getUser_1 (UserEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_userName)))
                (if (null (JR.lexicalField this 'f_user))
                    (progn
                    (cl-return-from jreturn nil))))
                (progn
                (cl-return-from jreturn nil)))
            (cl-return-from jreturn (jm_isValid_0 (JR.lexicalField this 'f_user)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this EditValidationUserView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (eq (jm_isValid_1 (UserName.jm_getInstance_0) (JR.lexicalField this 'f_userName)) t)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "User Name is valid" this "validationInfo()")))
                (setf (JR.lexicalField this 'f_user) (jm_getUser_1 (UserEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_userName)))
                (if (null (JR.lexicalField this 'f_user))
                    (progn
                    (jm_append_1 l_stringBuffer "User does not exist.<br />")
                    (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
                (progn
                (jm_append_1 l_stringBuffer "User Name is not valid.<br />")
                (cl-return-from jreturn (jm_toString_0 l_stringBuffer))))
            (if (eq (jm_isValid_0 (JR.lexicalField this 'f_user)) nil)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "User exists but is invalid - Probably manually modified" this "validationInfo()")))
                (jm_append_1 l_stringBuffer "User data is not valid - Please call administrator.<br />")
                (jm_append_1 l_stringBuffer (jm_validationInfo_0 (JR.lexicalField this 'f_user)))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this EditValidationUserView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this EditValidationUserView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this EditValidationUserView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote UserView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "EditValidationUserView" "UserView")
(JR.inheritStatics "EditValidationUserView" "ValidationComponentInterface")


(JR.classPackage "EditValidationUserView" "views.admin.user")

