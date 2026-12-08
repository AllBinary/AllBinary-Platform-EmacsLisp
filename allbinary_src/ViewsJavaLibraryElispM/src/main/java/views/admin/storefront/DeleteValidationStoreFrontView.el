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
;;;; package views.admin.storefront

(defclass DeleteValidationStoreFrontView (StoreFrontComponent)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote DeleteValidationStoreFrontView) (quote (ValidationComponentInterface )))

    
(defun DeleteValidationStoreFrontView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'DeleteValidationStoreFrontView)))
    (DeleteValidationStoreFrontView.jinit_1 this l_transformInfoInterface)
    this))

(defun DeleteValidationStoreFrontView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "StoreFrontComponent" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this DeleteValidationStoreFrontView))
  (let (l_valid)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (if (eq (jm_isNameValid_0 (JR.lexicalField this 'f_newStoreFrontInterface)) nil)
                (progn
                (setf l_valid nil)))
            (if (null (StoreFrontFactory.jm_getInstance_1 (jm_getName_0 (JR.lexicalField this 'f_newStoreFrontInterface))))
                (progn
                (setf l_valid nil)))
            (setf (JR.lexicalField this 'f_newStoreFrontInterface) (StoreFrontFactory.jm_getInstance_1 (jm_getName_0 (JR.lexicalField this 'f_newStoreFrontInterface))))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this DeleteValidationStoreFrontView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (eq (jm_isNameValid_0 (JR.lexicalField this 'f_newStoreFrontInterface)) nil)
                (progn
                (jm_append_1 l_stringBuffer (jm_nameValidationInfo_0 (JR.lexicalField this 'f_newStoreFrontInterface)))))
            (if (null (StoreFrontFactory.jm_getInstance_1 (jm_getName_0 (JR.lexicalField this 'f_newStoreFrontInterface))))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.str (JR.lexicalField this 'f_newStoreFrontInterface)) " does not exist.<br>"))))
            (cl-return-from jreturn "Unkown Error")) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this DeleteValidationStoreFrontView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this DeleteValidationStoreFrontView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this DeleteValidationStoreFrontView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote StoreFrontComponent) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "DeleteValidationStoreFrontView" "StoreFrontComponent")
(JR.inheritStatics "DeleteValidationStoreFrontView" "ValidationComponentInterface")


(JR.classPackage "DeleteValidationStoreFrontView" "views.admin.storefront")

