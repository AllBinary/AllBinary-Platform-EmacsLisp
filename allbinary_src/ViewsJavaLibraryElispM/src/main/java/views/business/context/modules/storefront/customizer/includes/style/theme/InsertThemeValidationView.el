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
;;;; package views.business.context.modules.storefront.customizer.includes.style.theme

(defclass InsertThemeValidationView (ThemeCustomizerView)
  ((f_logUtil :initform nil)
   (f_requestHashMap :initform nil)))

(JR.registerInterfaces (quote InsertThemeValidationView) (quote (ValidationComponentInterface )))

    
(defun InsertThemeValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'InsertThemeValidationView)))
    (InsertThemeValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun InsertThemeValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ThemeCustomizerView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this "started")))
        (setf (JR.lexicalField this 'f_requestHashMap) (jm_toHashMap_0 (NameSpaceRequestParams.jnew_1 (jm_getPageContext_0 this))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this "begin loading theme")))))
  this)

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this InsertThemeValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this InsertThemeValidationView))
  (let (l_isValid l_themeValidation)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_isValid t)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Started Validation" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (setf l_themeValidation (ThemeValidation.jnew_2 (jm_getTransformInfoInterface_0 this) (JR.lexicalField this 'f_requestHashMap)))
            (if (eq (jm_isValid_0 l_themeValidation) nil)
                (progn
                (setf l_isValid nil)))
            (setf (JR.lexicalField this 'f_validationInterface) (jm_getCssStyleValidation_0 l_themeValidation))
            (setf l_isValid (jm_isValid_0 (JR.lexicalField this 'f_validationInterface)))
            (if (eq l_isValid t)
                (progn
                (jm_insert_2 (CustomizerUtil.jm_getInstance_0) (jm_getTransformInfoInterface_0 this) (JR.lexicalField this 'f_validationInterface))))
            (cl-return-from jreturn l_isValid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this InsertThemeValidationView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this InsertThemeValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this InsertThemeValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this InsertThemeValidationView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_generate_2 (StoreCustomizerComponentUtil.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (jm_getTransformInfoInterface_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this InsertThemeValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote ThemeCustomizerView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "InsertThemeValidationView" "ThemeCustomizerView")
(JR.inheritStatics "InsertThemeValidationView" "ValidationComponentInterface")


(JR.classPackage "InsertThemeValidationView" "views.business.context.modules.storefront.customizer.includes.style.theme")

