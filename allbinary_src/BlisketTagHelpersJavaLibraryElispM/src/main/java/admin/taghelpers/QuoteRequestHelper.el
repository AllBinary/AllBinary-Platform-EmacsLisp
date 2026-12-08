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

;TWB - Am I missing the correct Quote Request? Probably not
(defclass QuoteRequestHelper (ModifyTable)
  ((f_logUtil :initform nil)
   (f_weblisketSession :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_quoteRequest :initform nil)))

    
(defun QuoteRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'QuoteRequestHelper)))
    (QuoteRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun QuoteRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "ModifyTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_request l_storeName)
    (cl-block jreturn
        (setf l_request (jm_getRequest_0 l_pageContext))
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_pageContext))
        (setf (JR.lexicalField this 'f_quoteRequest) (QuoteRequest.jnew_2 (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)) l_request))
        (setf l_storeName (jm_get_1 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (if (not (null l_storeName))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName))))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this QuoteRequestHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isValid_0 (JR.lexicalField this 'f_quoteRequest))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this QuoteRequestHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_validationInfo_0 (JR.lexicalField this 'f_quoteRequest))))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this QuoteRequestHelper))
  (let (l_values l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_values (jm_toVector_0 (JR.lexicalField this 'f_quoteRequest)))
            (jm_insert_1 (jm_getQuoteRequestEntityInstance_0 (QuoteRequestEntityFactory.jm_getInstance_0)) l_values)
            (setf l_success "New QuoteRequest Successfully added to the QuoteRequest Table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "add()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add QuoteRequest")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "add()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this QuoteRequestHelper))
  (let (l_values l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_values (jm_toHashMap_0 (JR.lexicalField this 'f_quoteRequest)))
            (jm_update_2 (jm_getQuoteRequestEntityInstance_0 (QuoteRequestEntityFactory.jm_getInstance_0)) (jm_getUserName_0 (JR.lexicalField this 'f_quoteRequest)) l_values)
            (setf l_success "New QuoteRequest Successfully updated")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to update QuoteRequest")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this QuoteRequestHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED)))))
(JR.inheritStatics "QuoteRequestHelper" "ModifyTable")


(JR.classPackage "QuoteRequestHelper" "admin.taghelpers")

