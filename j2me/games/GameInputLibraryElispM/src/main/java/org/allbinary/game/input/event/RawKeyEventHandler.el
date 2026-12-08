;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.input.event

(defclass RawKeyEventHandler (JObject)
  ((f_logUtil :initform nil)
   (f_eventListenerInterfaceList :initform nil)))

(defvar RawKeyEventHandler.jcell_instance :jnone)
(defun RawKeyEventHandler.jstatic_instance ()
  (when (eq RawKeyEventHandler.jcell_instance :jnone) (setq RawKeyEventHandler.jcell_instance nil) (setq RawKeyEventHandler.jcell_instance (RawKeyEventHandler.jnew_0)))
  RawKeyEventHandler.jcell_instance)
(defun RawKeyEventHandler.jset_instance (value) (setq RawKeyEventHandler.jcell_instance value))
(gv-define-simple-setter RawKeyEventHandler.jstatic_instance RawKeyEventHandler.jset_instance)

(defvar RawKeyEventHandler.jcell_TOTAL_LISTENERS :jnone)
(defun RawKeyEventHandler.jstatic_TOTAL_LISTENERS ()
  (when (eq RawKeyEventHandler.jcell_TOTAL_LISTENERS :jnone) (setq RawKeyEventHandler.jcell_TOTAL_LISTENERS nil) (setq RawKeyEventHandler.jcell_TOTAL_LISTENERS "Total Listeners: "))
  RawKeyEventHandler.jcell_TOTAL_LISTENERS)
(defun RawKeyEventHandler.jset_TOTAL_LISTENERS (value) (setq RawKeyEventHandler.jcell_TOTAL_LISTENERS value))
(gv-define-simple-setter RawKeyEventHandler.jstatic_TOTAL_LISTENERS RawKeyEventHandler.jset_TOTAL_LISTENERS)

(defvar RawKeyEventHandler.jcell_LISTENER_LABEL :jnone)
(defun RawKeyEventHandler.jstatic_LISTENER_LABEL ()
  (when (eq RawKeyEventHandler.jcell_LISTENER_LABEL :jnone) (setq RawKeyEventHandler.jcell_LISTENER_LABEL nil) (setq RawKeyEventHandler.jcell_LISTENER_LABEL " Listener: "))
  RawKeyEventHandler.jcell_LISTENER_LABEL)
(defun RawKeyEventHandler.jset_LISTENER_LABEL (value) (setq RawKeyEventHandler.jcell_LISTENER_LABEL value))
(gv-define-simple-setter RawKeyEventHandler.jstatic_LISTENER_LABEL RawKeyEventHandler.jset_LISTENER_LABEL)

    
(defun RawKeyEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RawKeyEventHandler.jstatic_instance)))))

    
(defun RawKeyEventHandler.jnew_0 ()
  (let ((this (make-instance 'RawKeyEventHandler)))
    (RawKeyEventHandler.jinit_0 this)
    this))

(defun RawKeyEventHandler.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_eventListenerInterfaceList) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this RawKeyEventHandler))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_eventListenerInterfaceList) (BasicArrayListD.jnew_0)))))

    
(unless (fboundp 'jm_addListeners_1) (cl-defgeneric jm_addListeners_1 (this p1)))
(cl-defmethod jm_addListeners_1 ((this RawKeyEventHandler) l_vector)
  (let (l_eventListenerInterface l_size l_index)
    (cl-block jreturn
        (setf l_eventListenerInterface nil)
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_eventListenerInterface (jm_get_1 l_vector l_index))
            (jm_addListener_1 this l_eventListenerInterface))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_addListenerSingleThreaded_1) (cl-defgeneric jm_addListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_addListenerSingleThreaded_1 ((this RawKeyEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))))))

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this RawKeyEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))))))

    
(unless (fboundp 'jm_removeListenerSingleThreaded_1) (cl-defgeneric jm_removeListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_removeListenerSingleThreaded_1 ((this RawKeyEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this RawKeyEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_3) (cl-defgeneric jm_fireEvent_3 (this p1 p2 p3)))
(cl-defmethod jm_fireEvent_3 ((this RawKeyEventHandler) l_keyCode l_deviceId l_repeated)
  (let (l_eventListenerInterface l_index l_commonStrings)
    (cl-block jreturn
        (setf l_eventListenerInterface nil)
        (setf l_index 0)
        (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (jm_get_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_index))
                (jm_process_4 this l_keyCode l_deviceId l_repeated l_eventListenerInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_process_4) (cl-defgeneric jm_process_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_process_4 ((this RawKeyEventHandler) l_keyCode l_deviceId l_repeated l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_onEventRaw_3 l_eventListenerInterface l_keyCode l_deviceId l_repeated))))

    
(unless (fboundp 'jm_getEventListenerInterfaceListP_0) (cl-defgeneric jm_getEventListenerInterfaceListP_0 (this)))
(cl-defmethod jm_getEventListenerInterfaceListP_0 ((this RawKeyEventHandler))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_eventListenerInterfaceList)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this RawKeyEventHandler))
  (let (l_stringBuffer l_eventListenerInterface l_index l_commonStrings)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (RawKeyEventHandler.jstatic_TOTAL_LISTENERS))
        (jm_appendint_1 l_stringBuffer (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
        (setf l_eventListenerInterface nil)
        (setf l_index 0)
        (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (jm_get_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_index))
                (jm_append_1 l_stringBuffer (RawKeyEventHandler.jstatic_LISTENER_LABEL))
                (jm_append_1 l_stringBuffer (jm_toString_0 l_eventListenerInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_TOSTRING) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "RawKeyEventHandler" "org.allbinary.game.input.event")

