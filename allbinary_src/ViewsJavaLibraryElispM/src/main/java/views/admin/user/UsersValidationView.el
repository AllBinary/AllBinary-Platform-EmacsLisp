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

(defclass UsersValidationView (UsersView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote UsersValidationView) (quote (ValidationComponentInterface )))

    
(defun UsersValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'UsersValidationView)))
    (UsersValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun UsersValidationView.jinit_1 (this l_transformInfoInterface)
  (let (l_httpTransformInfoInterface l_role l_userRole)
    (cl-block jreturn
        (progn (JR.superInit "UsersView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (setf l_httpTransformInfoInterface (jm_getTransformInfoInterface_0 this))
        (setf l_role (jm_get_1 (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (JR.toString (UserRoleData.jstatic_NAME))))
        (setf l_userRole (UserRoleB.jm_getRole_1 l_role))
        (setf (JR.lexicalField this 'f_userVector) (jm_getUsersWithRole_1 (UserEntityFactory.jm_getInstance_0) l_userRole))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this UsersValidationView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (> (jm_size_0 (JR.lexicalField this 'f_userVector)) 0)
                (progn
                (cl-return-from jreturn t))
                (progn
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this UsersValidationView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn "No Users")) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this UsersValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this UsersValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this UsersValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote UsersView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "UsersValidationView" "UsersView")
(JR.inheritStatics "UsersValidationView" "ValidationComponentInterface")


(JR.classPackage "UsersValidationView" "views.admin.user")

