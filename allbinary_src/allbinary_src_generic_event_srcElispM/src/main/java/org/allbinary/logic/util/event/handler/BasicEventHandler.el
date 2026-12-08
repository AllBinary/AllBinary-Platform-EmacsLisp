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
   (f_eventListenerInterfaceList :initform nil)))

(JR.registerInterfaces (quote BasicEventHandler) (quote (BasicEventHandlerInterface )))

(defvar BasicEventHandler.jcell_PERFORMANCE_MESSAGE :jnone)
(defun BasicEventHandler.jstatic_PERFORMANCE_MESSAGE ()
  (when (eq BasicEventHandler.jcell_PERFORMANCE_MESSAGE :jnone) (setq BasicEventHandler.jcell_PERFORMANCE_MESSAGE nil) (setq BasicEventHandler.jcell_PERFORMANCE_MESSAGE "Use Custom onEvent Methods for needed optimization"))
  BasicEventHandler.jcell_PERFORMANCE_MESSAGE)
(defun BasicEventHandler.jset_PERFORMANCE_MESSAGE (value) (setq BasicEventHandler.jcell_PERFORMANCE_MESSAGE value))
(gv-define-simple-setter BasicEventHandler.jstatic_PERFORMANCE_MESSAGE BasicEventHandler.jset_PERFORMANCE_MESSAGE)

    
(defun BasicEventHandler.jnew_0 ()
  (let ((this (make-instance 'BasicEventHandler)))
    (BasicEventHandler.jinit_0 this)
    this))

(defun BasicEventHandler.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_eventListenerInterfaceList) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicEventHandler))
  (let (l_stringBuffer l_LISTENER l_eventListenerInterface l_index l_commonStrings)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_LISTENER " Listener: ")
        (jm_append_1 l_stringBuffer "Total Listeners: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
        (setf l_eventListenerInterface nil)
        (setf l_index 0)
        (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (aref (slot-value (JR.lexicalField this 'f_eventListenerInterfaceList) 'f_objectArray) l_index))
                (jm_append_1 l_stringBuffer l_LISTENER)
                (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) l_eventListenerInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_TOSTRING) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this BasicEventHandler))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_eventListenerInterfaceList) (BasicArrayListD.jnew_0)))))

    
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
  (let (l_index l_eventListenerInterface l_commonStrings)
    (cl-block jreturn
        (setf l_index 0)
        (setf l_eventListenerInterface nil)
        (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (aref (slot-value (JR.lexicalField this 'f_eventListenerInterfaceList) 'f_objectArray) l_index))
                (jm_process_2 this l_eventObject l_eventListenerInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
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
(JR.inheritStatics "BasicEventHandler" "BasicEventHandlerInterface")


(JR.classPackage "BasicEventHandler" "org.allbinary.logic.util.event.handler")

