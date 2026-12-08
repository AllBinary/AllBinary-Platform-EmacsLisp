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

(defclass UpGameKeyEventHandlerBase (BasicEventHandler)
  ((f_list :initform nil)))

(defvar UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS :jnone)
(defun UpGameKeyEventHandlerBase.jstatic_TOTAL_LISTENERS ()
  (when (eq UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS :jnone) (setq UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS nil) (setq UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS " Total PlayerGameInput Listeners: "))
  UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS)
(defun UpGameKeyEventHandlerBase.jset_TOTAL_LISTENERS (value) (setq UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS value))
(gv-define-simple-setter UpGameKeyEventHandlerBase.jstatic_TOTAL_LISTENERS UpGameKeyEventHandlerBase.jset_TOTAL_LISTENERS)

(defvar UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL :jnone)
(defun UpGameKeyEventHandlerBase.jstatic_LISTENER_LABEL ()
  (when (eq UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL :jnone) (setq UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL nil) (setq UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL " PlayerGameInput Listener: "))
  UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL)
(defun UpGameKeyEventHandlerBase.jset_LISTENER_LABEL (value) (setq UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL value))
(gv-define-simple-setter UpGameKeyEventHandlerBase.jstatic_LISTENER_LABEL UpGameKeyEventHandlerBase.jset_LISTENER_LABEL)

    
(defun UpGameKeyEventHandlerBase.jnew_0 ()
  (let ((this (make-instance 'UpGameKeyEventHandlerBase)))
    (UpGameKeyEventHandlerBase.jinit_0 this)
    this))

(defun UpGameKeyEventHandlerBase.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this UpGameKeyEventHandlerBase) l_playerGameInput)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_playerGameInput))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_playerGameInput))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this UpGameKeyEventHandlerBase))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (JR.superCall (quote BasicEventHandler) (function jm_removeAllListeners_0) this))))

    
(unless (fboundp 'jm_removeListenerSingleThreaded_1) (cl-defgeneric jm_removeListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_removeListenerSingleThreaded_1 ((this UpGameKeyEventHandlerBase) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListenerSingleThreaded_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this UpGameKeyEventHandlerBase) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListener_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_1) (cl-defgeneric jm_fireEvent_1 (this p1)))
(cl-defmethod jm_fireEvent_1 ((this UpGameKeyEventHandlerBase) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_playerGameInput l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_playerGameInput (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
                (jm_onUpGameKeyEvent_1 l_playerGameInput l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (JR.superCall (quote BasicEventHandler) (function jm_fireEvent_1) this l_eventObject)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this UpGameKeyEventHandlerBase) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_upGameKeyEventListenerInterface)
    (cl-block jreturn
        (setf l_upGameKeyEventListenerInterface l_eventListenerInterface)
        (jm_onUpGameKeyEvent_1 l_upGameKeyEventListenerInterface l_eventObject)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this UpGameKeyEventHandlerBase))
  (let (l_stringBuffer l_size l_eventListenerInterface l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (jm_append_1 l_stringBuffer (JR.superCall (quote BasicEventHandler) (function jm_toString_0) this))
        (jm_append_1 l_stringBuffer (UpGameKeyEventHandlerBase.jstatic_TOTAL_LISTENERS))
        (jm_appendint_1 l_stringBuffer l_size)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (jm_append_1 l_stringBuffer (UpGameKeyEventHandlerBase.jstatic_LISTENER_LABEL))
                (jm_append_1 l_stringBuffer (jm_toString_0 l_eventListenerInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_TOSTRING) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "UpGameKeyEventHandlerBase" "BasicEventHandler")


(JR.classPackage "UpGameKeyEventHandlerBase" "org.allbinary.game.input.event")

