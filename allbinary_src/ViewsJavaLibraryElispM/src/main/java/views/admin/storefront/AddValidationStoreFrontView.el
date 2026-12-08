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

(defclass AddValidationStoreFrontView (HttpContextView)
  ((f_logUtil :initform nil)
   (f_newStoreFrontInterface :initform nil)))

(JR.registerInterfaces (quote AddValidationStoreFrontView) (quote (ValidationComponentInterface )))

    
(defun AddValidationStoreFrontView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'AddValidationStoreFrontView)))
    (AddValidationStoreFrontView.jinit_1 this l_transformInfoInterface)
    this))

(defun AddValidationStoreFrontView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpContextView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_newStoreFrontInterface) (StoreFront.jnew_1 (jm_getRequest_0 (jm_getPageContext_0 this))))
        (if (null (jm_getName_0 (JR.lexicalField this 'f_newStoreFrontInterface)))
            (progn
            (jm_setName_1 (JR.lexicalField this 'f_newStoreFrontInterface) (jm_getStoreName_0 (jm_getWeblisketSession_0 this)))))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this AddValidationStoreFrontView))
  (let (l_valid)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (if (eq (jm_isValid_0 (JR.lexicalField this 'f_newStoreFrontInterface)) nil)
                (progn
                (setf l_valid nil)))
            (if (not (null (StoreFrontFactory.jm_getInstance_1 (jm_getName_0 (JR.lexicalField this 'f_newStoreFrontInterface)))))
                (progn
                (setf l_valid nil)))
            (if (jm_isFile_0 (AbFile.jm_createAbFileFromAbPath_1 (AbPath.jnew_2 (jm_getStoreViewsPath_0 this) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
                (progn
                (setf l_valid nil)))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getStoreViewsPath_0) (cl-defgeneric jm_getStoreViewsPath_0 (this)))
(cl-defmethod jm_getStoreViewsPath_0 ((this AddValidationStoreFrontView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_newStoreFrontInterface)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this AddValidationStoreFrontView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (eq (jm_isValid_0 (JR.lexicalField this 'f_newStoreFrontInterface)) nil)
                (progn
                (jm_append_1 l_stringBuffer (jm_validationInfo_0 (JR.lexicalField this 'f_newStoreFrontInterface)))))
            (if (not (null (StoreFrontFactory.jm_getInstance_1 (jm_getName_0 (JR.lexicalField this 'f_newStoreFrontInterface)))))
                (progn
                (jm_append_1 l_stringBuffer "Store name already used<br/>")))
            (if (jm_isFile_0 (AbFile.jm_createAbFileFromAbPath_1 (AbPath.jnew_2 (jm_getStoreViewsPath_0 this) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
                (progn
                (jm_append_1 l_stringBuffer "Store name clashes with template name<br/>")))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this AddValidationStoreFrontView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this AddValidationStoreFrontView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this AddValidationStoreFrontView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_view_1 (ValidationOnlyTempUtil.jm_getInstance_0) this)))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this AddValidationStoreFrontView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HttpContextView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "AddValidationStoreFrontView" "HttpContextView")
(JR.inheritStatics "AddValidationStoreFrontView" "ValidationComponentInterface")


(JR.classPackage "AddValidationStoreFrontView" "views.admin.storefront")

