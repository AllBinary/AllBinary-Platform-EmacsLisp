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
;;;; package views.admin.storefront.statistics

;extends StoreFrontComponent
(defclass ValidationStoreFrontStatisticsView (StoreFrontStatisticsComponent)
  ((f_logUtil :initform nil)
   (f_newStoreFrontInterface :initform nil)))

(JR.registerInterfaces (quote ValidationStoreFrontStatisticsView) (quote (ValidationComponentInterface )))

    
(defun ValidationStoreFrontStatisticsView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'ValidationStoreFrontStatisticsView)))
    (ValidationStoreFrontStatisticsView.jinit_1 this l_transformInfoInterface)
    this))

(defun ValidationStoreFrontStatisticsView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "StoreFrontStatisticsComponent" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ValidationStoreFrontStatisticsView))
  (let (l_valid)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ValidationStoreFrontStatisticsView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Never")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this ValidationStoreFrontStatisticsView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this ValidationStoreFrontStatisticsView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this ValidationStoreFrontStatisticsView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote StoreFrontStatisticsComponent) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "ValidationStoreFrontStatisticsView" "StoreFrontStatisticsComponent")
(JR.inheritStatics "ValidationStoreFrontStatisticsView" "ValidationComponentInterface")


(JR.classPackage "ValidationStoreFrontStatisticsView" "views.admin.storefront.statistics")

