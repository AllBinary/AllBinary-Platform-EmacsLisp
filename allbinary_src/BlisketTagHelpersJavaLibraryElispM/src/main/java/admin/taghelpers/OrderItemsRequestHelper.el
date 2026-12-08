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

(defclass OrderItemsRequestHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_request :initform nil)
   (f_id :initform nil)
   (f_groupId :initform nil)
   (f_status :initform nil)))

    
(defun OrderItemsRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'OrderItemsRequestHelper)))
    (OrderItemsRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun OrderItemsRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this OrderItemsRequestHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderData.jstatic_ID)))
        (setf (JR.lexicalField this 'f_groupId) (jm_getParameter_1 (JR.lexicalField this 'f_request) (ShippingMethodData.jstatic_GROUP)))
        (setf (JR.lexicalField this 'f_status) (jm_getParameter_1 (JR.lexicalField this 'f_request) (OrderHistoryData.jstatic_STATUS))))))

    
(unless (fboundp 'jm_setOrderStatus_1) (cl-defgeneric jm_setOrderStatus_1 (this p1)))
(cl-defmethod jm_setOrderStatus_1 ((this OrderItemsRequestHelper) l_newStatus)
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (null l_newStatus)
                (progn
                (setf l_newStatus (JR.lexicalField this 'f_status))))
            (setf l_success (JR.concat "Status successfully set to: " l_newStatus))
            (jm_setStatus_3 (OrderItemsEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_id) (JR.lexicalField this 'f_groupId) l_newStatus)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "setOrderStatus(newStatus)")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to view order table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setOrderStatus(newStatus)" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setOrderStatus_0) (cl-defgeneric jm_setOrderStatus_0 (this)))
(cl-defmethod jm_setOrderStatus_0 ((this OrderItemsRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (JR.concat "Status successfully set to: " (JR.lexicalField this 'f_status)))
            (jm_setStatus_3 (OrderItemsEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_id) (JR.lexicalField this 'f_groupId) (JR.lexicalField this 'f_status))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "setOrderStatus(newStatus)")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to view order table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setOrderStatus(newStatus)" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "OrderItemsRequestHelper" "TagHelper")


(JR.classPackage "OrderItemsRequestHelper" "admin.taghelpers")

