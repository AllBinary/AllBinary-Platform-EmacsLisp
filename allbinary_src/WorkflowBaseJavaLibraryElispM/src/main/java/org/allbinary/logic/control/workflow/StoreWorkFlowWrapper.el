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

(defclass StoreWorkFlowWrapper (WorkFlowWrapper)
  ((f_logUtil :initform nil)))

    
(defun StoreWorkFlowWrapper.jnew_1 (l_anyType)
  (let ((this (make-instance 'StoreWorkFlowWrapper)))
    (StoreWorkFlowWrapper.jinit_1 this l_anyType)
    this))

(defun StoreWorkFlowWrapper.jinit_1 (this l_anyType)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "WorkFlowWrapper" 1 this l_anyType)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this StoreWorkFlowWrapper))
  (let (l_helperClass l_method l_result l_error l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_helperClass (JR.className (jm_getWorkFlowObject_0 this)))
            (setf l_method (jm_getMethod_2 l_helperClass "getStoreName" nil))
            (setf l_result (jm_invoke_2 l_method (jm_getWorkFlowObject_0 this) nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Reflection Exception")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "getStoreName()" l_e)))
            (JR.throw (JR.newException "Exception" l_error)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StoreWorkFlowWrapper" "WorkFlowWrapper")


(JR.classPackage "StoreWorkFlowWrapper" "org.allbinary.logic.control.workflow")

