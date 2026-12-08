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
;;;; package org.allbinary.logic.communication.smtp.event.handler

(defclass UserEmailEventHandler (JObject)
  ((f_emailVector :initform nil)
   (f_emailInfo :initform nil)
   (f_userEmailEventNameData :initform nil)))

    
(defun UserEmailEventHandler.jnew_0 ()
  (let ((this (make-instance 'UserEmailEventHandler)))
    (UserEmailEventHandler.jinit_0 this)
    this))

(defun UserEmailEventHandler.jinit_0 (this)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_emailVector) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_receiveEmailInfo_2) (cl-defgeneric jm_receiveEmailInfo_2 (this p1 p2)))
(cl-defmethod jm_receiveEmailInfo_2 ((this UserEmailEventHandler) l_userEmailEventNameData l_emailInfo)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailEventNameData) l_userEmailEventNameData)
        (setf (JR.lexicalField this 'f_emailInfo) l_emailInfo)
        (jm_fireEmailEvent_0 this))))

    
(JR.defmethod jm_addListener_1 ((this UserEmailEventHandler) l_vector)
  (JR.overload (list
    (list (lambda ( l_vector) 
  (let (l_size l_userEmailEventListenerInterface l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_userEmailEventListenerInterface (jm_get_1 l_vector l_index))
            (jm_addListener_1 this l_userEmailEventListenerInterface))
                (setf l_index (JR.i32 (+ l_index 1))))))))) (list "L:BasicArrayList"))
    (list (lambda ( l_emailEventListenerInterface) 
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_emailVector) l_emailEventListenerInterface)))) (list "L:UserEmailEventListenerInterface"))) l_vector))

    
    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this UserEmailEventHandler) l_emailEventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_emailVector) l_emailEventListenerInterface))))

    
(unless (fboundp 'jm_fireEmailEvent_0) (cl-defgeneric jm_fireEmailEvent_0 (this)))
(cl-defmethod jm_fireEmailEvent_0 ((this UserEmailEventHandler))
  (let (l_emailEvent l_size l_emailEventListenerInterface l_index)
    (cl-block jreturn
        (setf l_emailEvent (EmailEvent.jnew_4 this (JR.lexicalField this 'f_userEmailEventNameData) (JR.lexicalField this 'f_emailInfo) 0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_emailVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_emailEventListenerInterface (jm_get_1 (JR.lexicalField this 'f_emailVector) l_index))
            (jm_onEmailSendRequest_1 l_emailEventListenerInterface l_emailEvent))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "UserEmailEventHandler" "org.allbinary.logic.communication.smtp.event.handler")

