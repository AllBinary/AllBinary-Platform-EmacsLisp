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
;;;; package org.allbinary.game.input.event

(defclass DownKeyEventHandlerBase (BasicEventHandler)
  ((f_list :initform nil)))

(defvar DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS :jnone)
(defun DownKeyEventHandlerBase.jstatic_TOTAL_LISTENERS ()
  (when (eq DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS :jnone) (setq DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS nil) (setq DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS " Total PlayerGameInput Listeners: "))
  DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS)
(defun DownKeyEventHandlerBase.jset_TOTAL_LISTENERS (value) (setq DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS value))
(gv-define-simple-setter DownKeyEventHandlerBase.jstatic_TOTAL_LISTENERS DownKeyEventHandlerBase.jset_TOTAL_LISTENERS)

(defvar DownKeyEventHandlerBase.jcell_LISTENER_LABEL :jnone)
(defun DownKeyEventHandlerBase.jstatic_LISTENER_LABEL ()
  (when (eq DownKeyEventHandlerBase.jcell_LISTENER_LABEL :jnone) (setq DownKeyEventHandlerBase.jcell_LISTENER_LABEL nil) (setq DownKeyEventHandlerBase.jcell_LISTENER_LABEL " PlayerGameInput Listener: "))
  DownKeyEventHandlerBase.jcell_LISTENER_LABEL)
(defun DownKeyEventHandlerBase.jset_LISTENER_LABEL (value) (setq DownKeyEventHandlerBase.jcell_LISTENER_LABEL value))
(gv-define-simple-setter DownKeyEventHandlerBase.jstatic_LISTENER_LABEL DownKeyEventHandlerBase.jset_LISTENER_LABEL)

    
(defun DownKeyEventHandlerBase.jnew_0 ()
  (let ((this (make-instance 'DownKeyEventHandlerBase)))
    (DownKeyEventHandlerBase.jinit_0 this)
    this))

(defun DownKeyEventHandlerBase.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this DownKeyEventHandlerBase) l_playerGameInput)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_playerGameInput))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_playerGameInput))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this DownKeyEventHandlerBase))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (JR.superCall (quote BasicEventHandler) (function jm_removeAllListeners_0) this))))

    
(unless (fboundp 'jm_removeListenerSingleThreaded_1) (cl-defgeneric jm_removeListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_removeListenerSingleThreaded_1 ((this DownKeyEventHandlerBase) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListenerSingleThreaded_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this DownKeyEventHandlerBase) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListener_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEventI_1) (cl-defgeneric jm_fireEventI_1 (this p1)))
(cl-defmethod jm_fireEventI_1 ((this DownKeyEventHandlerBase) l_eventObject)
  (let (l_playerGameInput l_index l_eventListenerInterface)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_playerGameInput (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
                (jm_onDownKey_1 l_playerGameInput l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (setf l_index 0)
        (setf l_eventListenerInterface nil)
        (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (jm_get_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_index))
                (jm_processI_2 this l_eventObject l_eventListenerInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_fireEventForGameKeyEvent_1) (cl-defgeneric jm_fireEventForGameKeyEvent_1 (this p1)))
(cl-defmethod jm_fireEventForGameKeyEvent_1 ((this DownKeyEventHandlerBase) l_eventObject)
  (let (l_size l_playerGameInput l_index l_eventListenerInterface)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (progn
            (setf l_index l_size)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_playerGameInput (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
                (jm_onDownKeyEvent_1 l_playerGameInput l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (setf l_index 0)
        (setf l_eventListenerInterface nil)
        (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_eventListenerInterfaceList)))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (jm_get_1 (JR.lexicalField this 'f_eventListenerInterfaceList) l_index))
                (jm_processEvent_2 this l_eventObject l_eventListenerInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_processI_2) (cl-defgeneric jm_processI_2 (this p1 p2)))
(cl-defmethod jm_processI_2 ((this DownKeyEventHandlerBase) l_eventObject l_eventListenerInterface)
  (let (l_downKeyEventListenerInterface)
    (cl-block jreturn
        (setf l_downKeyEventListenerInterface l_eventListenerInterface)
        (jm_onDownKey_1 l_downKeyEventListenerInterface l_eventObject))))

    
(unless (fboundp 'jm_processEvent_2) (cl-defgeneric jm_processEvent_2 (this p1 p2)))
(cl-defmethod jm_processEvent_2 ((this DownKeyEventHandlerBase) l_eventObject l_eventListenerInterface)
  (let (l_downKeyEventListenerInterface)
    (cl-block jreturn
        (setf l_downKeyEventListenerInterface l_eventListenerInterface)
        (jm_onDownKeyEvent_1 l_downKeyEventListenerInterface l_eventObject))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this DownKeyEventHandlerBase))
  (let (l_stringBuffer l_eventListenerInterface l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.superCall (quote BasicEventHandler) (function jm_toString_0) this))
        (jm_append_1 l_stringBuffer (DownKeyEventHandlerBase.jstatic_TOTAL_LISTENERS))
        (jm_appendint_1 l_stringBuffer (jm_size_0 (JR.lexicalField this 'f_list)))
        (setf l_eventListenerInterface nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_size_0 (JR.lexicalField this 'f_list)))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (jm_append_1 l_stringBuffer (DownKeyEventHandlerBase.jstatic_LISTENER_LABEL))
                (jm_append_1 l_stringBuffer (jm_toString_0 l_eventListenerInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_TOSTRING) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "DownKeyEventHandlerBase" "BasicEventHandler")


(JR.classPackage "DownKeyEventHandlerBase" "org.allbinary.game.input.event")

