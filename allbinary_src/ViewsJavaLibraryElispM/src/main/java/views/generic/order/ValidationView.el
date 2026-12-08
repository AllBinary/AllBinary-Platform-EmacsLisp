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
;;;; package views.generic.order

(defclass ValidationView (OrderView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote ValidationView) (quote (ValidationComponentInterface )))

    
(defun ValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'ValidationView)))
    (ValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun ValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "OrderView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ValidationView))
  (let (l_valid l_orderItems)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (if (eq (jm_isIdValid_0 (JR.lexicalField this 'f_order)) nil)
                (progn
                (cl-return-from jreturn nil))
                (progn
                (setf (JR.lexicalField this 'f_orderHistory) (OrderHistoryFactory.jm_getInstance_1 (jm_getId_0 (JR.lexicalField this 'f_order))))
                (if (or (null (JR.lexicalField this 'f_orderHistory)) (eq (jm_isValid_0 (JR.lexicalField this 'f_orderHistory)) nil))
                    (progn
                    (cl-return-from jreturn nil)))
                (setf l_orderItems (OrderItemsEntity.jnew_0))
                (setf (JR.lexicalField this 'f_basketReview) (jm_getBasketReview_1 l_orderItems (jm_getId_0 (JR.lexicalField this 'f_order))))
                (if (or (null (JR.lexicalField this 'f_basketReview)) (eq (jm_isValid_0 (JR.lexicalField this 'f_basketReview)) nil))
                    (progn
                    (cl-return-from jreturn nil)))))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ValidationView))
  (let (l_stringBuffer l_orderItems)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (eq (jm_isIdValid_0 (JR.lexicalField this 'f_order)) nil)
                (progn
                (jm_append_1 l_stringBuffer (jm_getIdValidationInfo_0 (JR.lexicalField this 'f_order))))
                (progn
                (setf (JR.lexicalField this 'f_orderHistory) (OrderHistoryFactory.jm_getInstance_1 (jm_getId_0 (JR.lexicalField this 'f_order))))
                (if (or (null (JR.lexicalField this 'f_orderHistory)) (eq (jm_isValid_0 (JR.lexicalField this 'f_orderHistory)) nil))
                    (progn
                    (jm_append_1 l_stringBuffer "Order History data error for: ")
                    (jm_append_1 l_stringBuffer (jm_getId_0 (JR.lexicalField this 'f_order)))
                    (jm_append_1 l_stringBuffer "<br />")))
                (setf l_orderItems (OrderItemsEntity.jnew_0))
                (setf (JR.lexicalField this 'f_basketReview) (jm_getBasketReview_1 l_orderItems (jm_getId_0 (JR.lexicalField this 'f_order))))
                (if (null (JR.lexicalField this 'f_basketReview))
                    (progn
                    (jm_append_1 l_stringBuffer "Order Items data error - does not exist for: ")
                    (jm_append_1 l_stringBuffer (jm_getId_0 (JR.lexicalField this 'f_order)))
                    (jm_append_1 l_stringBuffer "<br />"))
                    (if (eq (jm_isValid_0 (JR.lexicalField this 'f_basketReview)) nil)
                    (progn
                    (jm_append_1 l_stringBuffer "Order Items data error - not valid for: ")
                    (jm_append_1 l_stringBuffer (jm_getId_0 (JR.lexicalField this 'f_order)))
                    (jm_append_1 l_stringBuffer "<br />"))))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this ValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this ValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this ValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote OrderView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "ValidationView" "OrderView")
(JR.inheritStatics "ValidationView" "ValidationComponentInterface")


(JR.classPackage "ValidationView" "views.generic.order")

