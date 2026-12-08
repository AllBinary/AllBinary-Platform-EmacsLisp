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
;;;; package views.generic.user

(defclass EditValidationView (UserView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote EditValidationView) (quote (ValidationComponentInterface )))

    
(defun EditValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'EditValidationView)))
    (EditValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun EditValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "UserView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this EditValidationView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (jm_isValid_1 (UserName.jm_getInstance_0) (jm_getUserName_0 (jm_getWeblisketSession_0 this))) nil)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Failed to validate username" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (setf (JR.lexicalField this 'f_user) (jm_getUser_1 (UserEntityFactory.jm_getInstance_0) (jm_getUserName_0 (jm_getWeblisketSession_0 this))))
            (if (null (JR.lexicalField this 'f_user))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "User does not exist" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (if (eq (jm_isValid_0 (JR.lexicalField this 'f_user)) nil)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "User exists but is invalid - Probably manually modified" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this EditValidationView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (eq (jm_isValid_1 (UserName.jm_getInstance_0) (jm_getUserName_0 (jm_getWeblisketSession_0 this))) nil)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Failed to validate username" this "validationInfo()")))
                (jm_append_1 l_stringBuffer "Session User Name is not valid - Your session data has been logged!")))
            (if (null (JR.lexicalField this 'f_user))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "User does not exist" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (jm_append_1 l_stringBuffer "User profile does not exist - Your session data has been logged!")))
            (if (eq (jm_isValid_0 (JR.lexicalField this 'f_user)) nil)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "User exists but is invalid - Probably manually modified" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (jm_append_1 l_stringBuffer (jm_validationInfo_0 (JR.lexicalField this 'f_user)))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this EditValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this EditValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this EditValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote UserView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "EditValidationView" "UserView")
(JR.inheritStatics "EditValidationView" "ValidationComponentInterface")


(JR.classPackage "EditValidationView" "views.generic.user")

