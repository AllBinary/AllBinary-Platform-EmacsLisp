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
;;;; package org.allbinary.logic.control.workflow

(defclass WorkFlowWrapper (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_anyType :initform nil)))

(JR.registerInterfaces (quote WorkFlowWrapper) (quote (WorkFlowInterface )))

    
(defun WorkFlowWrapper.jnew_1 (l_anyType)
  (let ((this (make-instance 'WorkFlowWrapper)))
    (WorkFlowWrapper.jinit_1 this l_anyType)
    this))

(defun WorkFlowWrapper.jinit_1 (this l_anyType)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_anyType) l_anyType)))
  this)

    
(unless (fboundp 'jm_getWorkFlowObject_0) (cl-defgeneric jm_getWorkFlowObject_0 (this)))
(cl-defmethod jm_getWorkFlowObject_0 ((this WorkFlowWrapper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_anyType)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this WorkFlowWrapper))
  (let (l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (JR.lexicalField this 'f_anyType)))
            (setf l_method (jm_getMethod_2 l_helperClass "getName" nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Reflection Exception")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getName()" l_e)))
            (JR.throw (JR.newException "Exception" l_error)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this WorkFlowWrapper))
  (let (l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (JR.lexicalField this 'f_anyType)))
            (setf l_method (jm_getMethod_2 l_helperClass "getStoreName" nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Reflection Exception")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getStoreName()" l_e)))
            (JR.throw (JR.newException "Exception" l_error)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this WorkFlowWrapper))
  (let (l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (JR.lexicalField this 'f_anyType)))
            (setf l_method (jm_getMethod_2 l_helperClass (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) nil))
            (setf l_result (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Reflection Exception")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e)))
            (JR.throw (JR.newException "Exception" l_error)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "WorkFlowWrapper" "WorkFlowInterface")


(JR.classPackage "WorkFlowWrapper" "org.allbinary.logic.control.workflow")

