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
;;;; package admin.taghelpers

(defclass OrderHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_weblisketSession :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_propertiesHashMap :initform nil)
   (f_pageContext :initform nil)
   (f_request :initform nil)))

    
(defun OrderHelper.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'OrderHelper)))
    (OrderHelper.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun OrderHelper.jinit_2 (this l_propertiesHashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
  (let (l_storeName)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_propertiesHashMap) l_propertiesHashMap)
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf l_storeName (jm_get_1 l_propertiesHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_storeName))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName))))
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))))
  this)

    
(unless (fboundp 'jm_setPaymentGateway_0) (cl-defgeneric jm_setPaymentGateway_0 (this)))
(cl-defmethod jm_setPaymentGateway_0 ((this OrderHelper))
  (let (l_paymentGatewayBoolean l_orderInterface l_requestPaymentGateway l_paymentGatewayEntityInterface l_paymentTypeVector l_paymentType l_paymentGatewayInterface l_paymentGateway l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentGatewayBoolean nil)
            (setf l_orderInterface (jm_getOrder_0 (JR.lexicalField this 'f_weblisketSession)))
            (setf l_requestPaymentGateway (jm_getParameter_1 (JR.lexicalField this 'f_request) (JR.toString (PaymentGatewayData.jstatic_NAME))))
            (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_requestPaymentGateway))
                (progn
                (jm_setPaymentMethod_1 (JR.lexicalField this 'f_weblisketSession) l_requestPaymentGateway)
                (jm_setPaymentMethod_1 l_orderInterface l_requestPaymentGateway)
                (setf l_paymentGatewayBoolean t)))
            (setf l_paymentGatewayEntityInterface (PaymentGatewayEntityFactory.jm_getInstance_0))
            (setf l_paymentTypeVector (jm_findPaymentTypeVectorByStore_1 l_paymentGatewayEntityInterface (jm_getStoreName_0 (JR.lexicalField this 'f_weblisketSession))))
            (if (= (jm_size_0 l_paymentTypeVector) 1)
                (progn
                (setf l_paymentType (jm_get_1 l_paymentTypeVector 0))
                (setf l_paymentGatewayInterface (jm_getPaymentGatewayInterface_2 l_paymentGatewayEntityInterface (jm_getStoreName_0 (JR.lexicalField this 'f_weblisketSession)) l_paymentType))
                (setf l_paymentGateway (jm_getName_0 l_paymentGatewayInterface))
                (jm_setPaymentMethod_1 (JR.lexicalField this 'f_weblisketSession) l_paymentGateway)
                (jm_setPaymentMethod_1 l_orderInterface l_paymentGateway)
                (setf l_paymentGatewayBoolean t)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Successfully set PaymentGateway Order: ")
                (jm_append_1 l_stringBuffer (jm_getId_0 l_orderInterface))
                (jm_append_1 l_stringBuffer " to: ")
                (jm_append_1 l_stringBuffer (jm_getPaymentMethod_0 l_orderInterface))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "setPaymentGateway()")))
            (cl-return-from jreturn l_paymentGatewayBoolean)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Failed to set PaymentGateway for Order: ")
                (condition-case jcaught (progn
                    (setf l_orderInterface (jm_getOrder_0 (JR.lexicalField this 'f_weblisketSession)))
                    (if (not (null l_orderInterface))
                        (progn
                        (jm_append_1 l_stringBuffer (jm_getId_0 l_orderInterface))
                        (jm_append_1 l_stringBuffer " to: ")
                        (jm_append_1 l_stringBuffer (jm_getPaymentMethod_0 l_orderInterface))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_ex (JR.caught jcaught)))
                    (jm_append_1 l_stringBuffer " Exception Getting"))) (t (signal (car jcaught) (cdr jcaught))))))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "setPaymentGateway()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this OrderHelper))
  (let (l_order l_result l_stringBuffer l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_order (jm_getOrder_0 (JR.lexicalField this 'f_weblisketSession)))
            (jm_setStoreName_1 l_order (jm_getName_0 (JR.lexicalField this 'f_storeFrontInterface)))
            (setf l_result (jm_process_2 (OrderProcessorUtil.jm_getInstance_0) (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)) l_order))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Successfully Processed Order: " l_result) this "processOrder()")))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Failed to Process Order: ")
            (condition-case jcaught (progn
                (jm_append_1 l_stringBuffer (jm_getId_0 (jm_getOrder_0 (JR.lexicalField this 'f_weblisketSession))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_ex (JR.caught jcaught)))
                (jm_append_1 l_stringBuffer " Exception Getting Id"))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_error (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "OrderHelper" "TagHelper")


(JR.classPackage "OrderHelper" "admin.taghelpers")

