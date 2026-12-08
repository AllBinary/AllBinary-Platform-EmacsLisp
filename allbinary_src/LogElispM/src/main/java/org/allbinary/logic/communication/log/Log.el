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
;;;; package org.allbinary.logic.communication.log

(defclass Log (JObject)
  ((f_logFormatUtil :initform nil)
   (f_specialMessage :initform nil)
   (f_anyType :initform nil)
   (f_functionName :initform nil)
   (f_exception :initform nil)))

    
(defun Log.jnew_4 (l_specialMessage l_anyType l_functionName l_exception)
  (let ((this (make-instance 'Log)))
    (Log.jinit_4 this l_specialMessage l_anyType l_functionName l_exception)
    this))

(defun Log.jinit_4 (this l_specialMessage l_anyType l_functionName l_exception)
    (setf (slot-value this 'f_logFormatUtil) (LogFormatUtil.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_specialMessage) l_specialMessage)
        (setf (JR.lexicalField this 'f_anyType) l_anyType)
        (setf (JR.lexicalField this 'f_functionName) l_functionName)
        (setf (JR.lexicalField this 'f_exception) l_exception)))
  this)

    
(unless (fboundp 'jm_getSpecialMessage_0) (cl-defgeneric jm_getSpecialMessage_0 (this)))
(cl-defmethod jm_getSpecialMessage_0 ((this Log))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_specialMessage)))))

    
(unless (fboundp 'jm_getObject_0) (cl-defgeneric jm_getObject_0 (this)))
(cl-defmethod jm_getObject_0 ((this Log))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_anyType)))))

    
(unless (fboundp 'jm_getFunctionName_0) (cl-defgeneric jm_getFunctionName_0 (this)))
(cl-defmethod jm_getFunctionName_0 ((this Log))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_functionName)))))

    
(unless (fboundp 'jm_getThrowable_0) (cl-defgeneric jm_getThrowable_0 (this)))
(cl-defmethod jm_getThrowable_0 ((this Log))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_exception)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Log))
  (let (l_className l_clazz)
    (cl-block jreturn
        (setf l_className (slot-value (CommonStrings.jm_getInstance_0) 'f_EMPTY))
        (setf l_clazz (JR.className (JR.lexicalField this 'f_anyType)))
        (if (not (null (jm_getName_0 l_clazz)))
            (progn
            (setf l_className (jm_getName_0 l_clazz))))
        (cl-return-from jreturn (jm_get_4 (JR.lexicalField this 'f_logFormatUtil) l_className (JR.lexicalField this 'f_functionName) (JR.lexicalField this 'f_specialMessage) (JR.lexicalField this 'f_exception))))))


(JR.classPackage "Log" "org.allbinary.logic.communication.log")

