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
;;;; package org.allbinary.logic.communication.smtp.event

(defclass EmailEvent (EventObject)
  ((f_emailInfo :initform nil)
   (f_userEmailEventNameData :initform nil)
   (f_attempts :initform 0)))

    
(defun EmailEvent.jnew_4 (l_emailEventHandler l_userEmailEventNameData l_emailInfo l_attempts)
  (let ((this (make-instance 'EmailEvent)))
    (EmailEvent.jinit_4 this l_emailEventHandler l_userEmailEventNameData l_emailInfo l_attempts)
    this))

(defun EmailEvent.jinit_4 (this l_emailEventHandler l_userEmailEventNameData l_emailInfo l_attempts)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "EventObject" 1 this l_emailEventHandler)
    
    
     nil)
        (setf (JR.lexicalField this 'f_userEmailEventNameData) l_userEmailEventNameData)
        (setf (JR.lexicalField this 'f_emailInfo) l_emailInfo)))
  this)

    
(unless (fboundp 'jm_getEmailInfo_0) (cl-defgeneric jm_getEmailInfo_0 (this)))
(cl-defmethod jm_getEmailInfo_0 ((this EmailEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_emailInfo)))))

    
(unless (fboundp 'jm_getAttempts_0) (cl-defgeneric jm_getAttempts_0 (this)))
(cl-defmethod jm_getAttempts_0 ((this EmailEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_attempts)))))

    
(unless (fboundp 'jm_setAttempts_1) (cl-defgeneric jm_setAttempts_1 (this p1)))
(cl-defmethod jm_setAttempts_1 ((this EmailEvent) l_attempts)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_attempts) l_attempts))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this EmailEvent))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "EmailEvent Log: \\n"))
        (jm_append_1 l_stringBuffer "Event Name: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_userEmailEventNameData)))
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getEmailInfo_0 this)))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nNumber of Attempts: "))
        (jm_appendint_1 l_stringBuffer (jm_getAttempts_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "EmailEvent" "EventObject")


(JR.classPackage "EmailEvent" "org.allbinary.logic.communication.smtp.event")

