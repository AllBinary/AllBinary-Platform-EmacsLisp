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
;;;; package org.allbinary.logic.util.event.handler

(defclass BasicEventHandler (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_eventStrings :initform nil)
   (f_eventListenerInterfaceList :initform nil)))

(JR.registerInterfaces (quote BasicEventHandler) (quote (BasicEventHandlerInterface )))

    
(defun BasicEventHandler.jnew_0 ()
  (let ((this (make-instance 'BasicEventHandler)))
    (BasicEventHandler.jinit_0 this)
    this))

(defun BasicEventHandler.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_eventStrings) (EventStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_eventListenerInterfaceList) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this BasicEventHandler))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_eventListenerInterfaceList) (BasicArrayListD.jnew_0)))))

    
(unless (fboundp 'jm_addListeners_1) (cl-defgeneric jm_addListeners_1 (this p1)))
(cl-defmethod jm_addListeners_1 ((this BasicEventHandler) l_vector)
  (let (l_eventListenerInterface l_size l_index)
    (cl-block jreturn
        (setf l_eventListenerInterface nil)
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_eventListenerInterface (jm_get_1 l_vector l_index))
            (jm_addListenerInterface_1 this l_eventListenerInterface))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_removeListeners_1) (cl-defgeneric jm_removeListeners_1 (this p1)))
(cl-defmethod jm_removeListeners_1 ((this BasicEventHandler) l_vector)
  (let (l_eventListenerInterface l_size l_index)
    (cl-block jreturn
        (setf l_eventListenerInterface nil)
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_eventListenerInterface (jm_get_1 l_vector l_index))
            (jm_removeListener_1 this l_eventListenerInterface))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_addListenerSingleThreaded_1) (cl-defgeneric jm_addListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_addListenerSingleThreaded_1 ((this BasicEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))))))

    
(unless (fboundp 'jm_addListenerInterface_1) (cl-defgeneric jm_addListenerInterface_1 (this p1)))
(cl-defmethod jm_addListenerInterface_1 ((this BasicEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))))))

    
(unless (fboundp 'jm_removeListenerSingleThreaded_1) (cl-defgeneric jm_removeListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_removeListenerSingleThreaded_1 ((this BasicEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this BasicEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_1) (cl-defgeneric jm_fireEvent_1 (this p1)))
(cl-defmethod jm_fireEvent_1 ((this BasicEventHandler) l_eventObject)
  (let (l_eventListenerInterface l_index)
    (cl-block jreturn
        (setf l_eventListenerInterface nil)
        (setf l_index 0)
        (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (jm_get_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_index))
                (jm_process_2 this l_eventObject l_eventListenerInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_eventStrings) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this BasicEventHandler) l_eventObject l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_onEvent_1 l_eventListenerInterface l_eventObject))))

    
(unless (fboundp 'jm_getEventListenerInterfaceListP_0) (cl-defgeneric jm_getEventListenerInterfaceListP_0 (this)))
(cl-defmethod jm_getEventListenerInterfaceListP_0 ((this BasicEventHandler))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_eventListenerInterfaceList)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicEventHandler))
  (let (l_stringBuffer l_eventListenerInterface l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_eventStrings) 'f_TOTAL_LISTENERS))
        (jm_appendint_1 l_stringBuffer (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
        (setf l_eventListenerInterface nil)
        (setf l_index 0)
        (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (jm_get_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_index))
                (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_eventStrings) 'f_LISTENER_LABEL))
                (jm_append_1 l_stringBuffer (jm_toString_0 l_eventListenerInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_TOSTRING) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "BasicEventHandler" "BasicEventHandlerInterface")


(JR.classPackage "BasicEventHandler" "org.allbinary.logic.util.event.handler")

