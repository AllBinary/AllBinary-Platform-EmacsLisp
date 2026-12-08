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

(defclass OrderHistoryRequestHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_request :initform nil)
   (f_id :initform nil)
   (f_groupId :initform nil)
   (f_status :initform nil)))

    
(defun OrderHistoryRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'OrderHistoryRequestHelper)))
    (OrderHistoryRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun OrderHistoryRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this OrderHistoryRequestHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderData.jstatic_ID)))
        (setf (JR.lexicalField this 'f_groupId) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingMethodData.jstatic_GROUP)))
        (setf (JR.lexicalField this 'f_status) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_STATUS))))))

    
(unless (fboundp 'jm_setOrderStatus_0) (cl-defgeneric jm_setOrderStatus_0 (this)))
(cl-defmethod jm_setOrderStatus_0 ((this OrderHistoryRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (/= (JR.compareTo (JR.lexicalField this 'f_groupId) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO)) 0)
                (progn
                (if (jm_isEverythingShipped_1 (OrderItemsEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_id))
                    (progn
                    (setf (JR.lexicalField this 'f_status) (OrderHistoryData.jstatic_SHIPPED)))
                    (progn
                    (setf (JR.lexicalField this 'f_status) (OrderHistoryData.jstatic_PARTIALLYSHIPPED))))))
            (setf l_success (JR.concat "Status successfully set to: " (JR.lexicalField this 'f_status)))
            (jm_setStatus_2 (OrderHistoryEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_id) (JR.lexicalField this 'f_status))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Success" this "setOrderStatus()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set order status")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setOrderStatus()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setOrderStatus_1) (cl-defgeneric jm_setOrderStatus_1 (this p1)))
(cl-defmethod jm_setOrderStatus_1 ((this OrderHistoryRequestHelper) l_newStatus)
  (let (l_success l_orderHistory l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (null l_newStatus)
                (progn
                (setf l_newStatus (JR.lexicalField this 'f_status))))
            (setf l_success (JR.concat "Status successfully set to: " l_newStatus))
            (jm_setStatus_2 (OrderHistoryEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_id) l_newStatus)
            (setf l_orderHistory (jm_getOrder_1 (OrderHistoryEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_id)))
            (jm_process_0 (OrderStatusEmail.jnew_2 (JR.lexicalField this 'f_abeClientInformation) l_orderHistory))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Success" this "setOrderStatus()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to view order table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setOrderStatus(newStatus)" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "OrderHistoryRequestHelper" "TagHelper")


(JR.classPackage "OrderHistoryRequestHelper" "admin.taghelpers")

