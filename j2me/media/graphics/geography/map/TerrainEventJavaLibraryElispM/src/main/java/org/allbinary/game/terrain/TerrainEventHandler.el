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
;;;; package org.allbinary.game.terrain

(defclass TerrainEventHandler (BasicEventHandler)
  ((f_list :initform nil)))

(defvar TerrainEventHandler.jcell_hashtable :jnone)
(defun TerrainEventHandler.jstatic_hashtable ()
  (when (eq TerrainEventHandler.jcell_hashtable :jnone) (setq TerrainEventHandler.jcell_hashtable nil) (setq TerrainEventHandler.jcell_hashtable (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))
  TerrainEventHandler.jcell_hashtable)
(defun TerrainEventHandler.jset_hashtable (value) (setq TerrainEventHandler.jcell_hashtable value))
(gv-define-simple-setter TerrainEventHandler.jstatic_hashtable TerrainEventHandler.jset_hashtable)

    
(defun TerrainEventHandler.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (setf (TerrainEventHandler.jstatic_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))))

    
(defun TerrainEventHandler.jm_getInstance_1 (l_anyType)
  (let (l_eventHandlerCanBeNull)
    (cl-block jreturn
        (setf l_eventHandlerCanBeNull (jm_get_1 (TerrainEventHandler.jstatic_hashtable) l_anyType))
        (if (null l_eventHandlerCanBeNull)
            (progn
            (setf l_eventHandlerCanBeNull (TerrainEventHandler.jnew_0))
            (jm_put_2 (TerrainEventHandler.jstatic_hashtable) l_anyType l_eventHandlerCanBeNull)))
        (cl-return-from jreturn l_eventHandlerCanBeNull))))

    
(defun TerrainEventHandler.jnew_0 ()
  (let ((this (make-instance 'TerrainEventHandler)))
    (TerrainEventHandler.jinit_0 this)
    this))

(defun TerrainEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this TerrainEventHandler) l_terrainEventListener)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_list) l_terrainEventListener))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_list) l_terrainEventListener))))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this TerrainEventHandler))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (JR.superCall (quote BasicEventHandler) (function jm_removeAllListeners_0) this))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this TerrainEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_list) l_eventListenerInterface)
        (JR.superCall (quote BasicEventHandler) (function jm_removeListener_1) this l_eventListenerInterface))))

    
(unless (fboundp 'jm_fireEvent_1) (cl-defgeneric jm_fireEvent_1 (this p1)))
(cl-defmethod jm_fireEvent_1 ((this TerrainEventHandler) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_terrainEventListener l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_list)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (condition-case jcaught (progn
                (setf l_terrainEventListener (jm_get_1 (JR.lexicalField this 'f_list) l_index))
                (jm_onTerrainEvent_1 l_terrainEventListener l_eventObject)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (EventStrings.jm_getInstance_0) 'f_FIRE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
        (JR.superCall (quote BasicEventHandler) (function jm_fireEvent_1) this l_eventObject)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this TerrainEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_terrainEventListenerInterface)
    (cl-block jreturn
        (setf l_terrainEventListenerInterface l_eventListenerInterface)
        (jm_onTerrainEvent_1 l_terrainEventListenerInterface l_eventObject)))))
(JR.inheritStatics "TerrainEventHandler" "BasicEventHandler")


(JR.classPackage "TerrainEventHandler" "org.allbinary.game.terrain")

