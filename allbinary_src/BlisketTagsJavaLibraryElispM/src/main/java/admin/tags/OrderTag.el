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
;;;; package admin.tags

(defclass OrderTag (CustomTagSupport)
  ((f_logUtil :initform nil)
   (f_command :initform nil)
   (f_storeName :initform nil)
   (f_propertiesHashMap :initform nil)))

    
(defun OrderTag.jnew_0 ()
  (let ((this (make-instance 'OrderTag)))
    (OrderTag.jinit_0 this)
    this))

(defun OrderTag.jinit_0 (this)
  (JR.superInit "CustomTagSupport" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setCommand_1) (cl-defgeneric jm_setCommand_1 (this p1)))
(cl-defmethod jm_setCommand_1 ((this OrderTag) l_command)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_command) l_command))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this OrderTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_value))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this OrderTag))
  (let (l_anyType l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (OrderHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_helperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_helperClass (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to Process Order: ")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setPaymentGateway_0) (cl-defgeneric jm_setPaymentGateway_0 (this)))
(cl-defmethod jm_setPaymentGateway_0 ((this OrderTag))
  (let (l_anyType l_addressHelperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (OrderHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "setPaymentGateway" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to setPaymentGateway for Order")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setPaymentGateway()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this OrderTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (JR.lexicalField this 'f_command)))
                (progn
                (setf (JR.lexicalField this 'f_propertiesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
                (jm_put_2 (JR.lexicalField this 'f_propertiesHashMap) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_storeName))
                (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_PROCESS)) 0)
                    (progn
                    (jm_process_0 this))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_command) (JR.toString (PaymentGatewayData.jstatic_NAME))) 0)
                    (progn
                    (if (eq (jm_setPaymentGateway_0 this) t)
                        (progn
                        (cl-return-from jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE)))))))))
            (cl-return-from jreturn (TagSupport.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "OrderTag" "CustomTagSupport")


(JR.classPackage "OrderTag" "admin.tags")

