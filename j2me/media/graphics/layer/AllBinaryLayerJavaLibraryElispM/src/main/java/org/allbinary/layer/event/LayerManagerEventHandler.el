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
;;;; package org.allbinary.layer.event

(defclass LayerManagerEventHandler (BasicEventHandler)
  ((f_list :initform nil)
   (f_CREATE :initform nil)
   (f_DELETE :initform nil)))

(defvar LayerManagerEventHandler.jcell_instance :jnone)
(defun LayerManagerEventHandler.jstatic_instance ()
  (when (eq LayerManagerEventHandler.jcell_instance :jnone) (setq LayerManagerEventHandler.jcell_instance nil) (setq LayerManagerEventHandler.jcell_instance (LayerManagerEventHandler.jnew_0)))
  LayerManagerEventHandler.jcell_instance)
(defun LayerManagerEventHandler.jset_instance (value) (setq LayerManagerEventHandler.jcell_instance value))
(gv-define-simple-setter LayerManagerEventHandler.jstatic_instance LayerManagerEventHandler.jset_instance)

    
(defun LayerManagerEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LayerManagerEventHandler.jstatic_instance)))))

    
(defun LayerManagerEventHandler.jnew_0 ()
  (let ((this (make-instance 'LayerManagerEventHandler)))
    (LayerManagerEventHandler.jinit_0 this)
    this))

(defun LayerManagerEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_CREATE) "Create")
    (setf (slot-value this 'f_DELETE) "Delete")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this LayerManagerEventHandler) l_layerManagerEventListener)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_layerManagerEventListener))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_layerManagerEventListener))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this LayerManagerEventHandler))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (JR.superCall (quote BasicEventHandler) (function jm_removeAllListeners_0) this))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this LayerManagerEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListener_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_1) (cl-defgeneric jm_fireEvent_1 (this p1)))
(cl-defmethod jm_fireEvent_1 ((this LayerManagerEventHandler) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_layerManagerEventListener l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_layerManagerEventListener (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
                (jm_onCreateLayerManagerEvent_1 l_layerManagerEventListener l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (JR.superCall (quote BasicEventHandler) (function jm_fireEvent_1) this l_eventObject)))))

    
(unless (fboundp 'jm_fireDeleteEvent_1) (cl-defgeneric jm_fireDeleteEvent_1 (this p1)))
(cl-defmethod jm_fireDeleteEvent_1 ((this LayerManagerEventHandler) l_eventObject)
  (let (l_layerManagerEventListener l_index l_eventListenerInterfaceList l_eventListenerInterface l_layerManagerEventListenerInterface l_listenerIndex)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_layerManagerEventListener (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
                (jm_onDeleteLayerManagerEvent_1 l_layerManagerEventListener l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (setf l_eventListenerInterfaceList (JR.lexicalField this 'f_eventListenerInterfaceList))
        (setf l_eventListenerInterface nil)
        (setf l_layerManagerEventListenerInterface nil)
        (setf l_listenerIndex 0)
        (cl-block jbreak (while (< l_listenerIndex (jm_size_0 l_eventListenerInterfaceList))
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_eventListenerInterface (aref (slot-value l_eventListenerInterfaceList 'f_objectArray) l_listenerIndex))
                (setf l_layerManagerEventListenerInterface l_eventListenerInterface)
                (jm_onDeleteLayerManagerEvent_1 l_layerManagerEventListenerInterface l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_listenerIndex (JR.i32 (+ l_listenerIndex 1)))))))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this LayerManagerEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_layerManagerEventListenerInterface)
    (cl-block jreturn
        (setf l_layerManagerEventListenerInterface l_eventListenerInterface)
        (jm_onCreateLayerManagerEvent_1 l_layerManagerEventListenerInterface l_eventObject)))))
(JR.inheritStatics "LayerManagerEventHandler" "BasicEventHandler")


(JR.classPackage "LayerManagerEventHandler" "org.allbinary.layer.event")

