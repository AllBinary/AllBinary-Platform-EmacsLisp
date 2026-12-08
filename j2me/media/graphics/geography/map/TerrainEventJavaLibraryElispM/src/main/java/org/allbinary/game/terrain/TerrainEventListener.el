;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.terrain

(defclass TerrainEventListener (JObject)
  ((f_list :initform nil)))

(JR.registerInterfaces (quote TerrainEventListener) (quote (TerrainEventListenerInterface )))

(defun TerrainEventListener.jnew_0 ()
  (let ((this (make-instance 'TerrainEventListener)))
    (TerrainEventListener.jinit_0 this)
    this))

(defun TerrainEventListener.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this TerrainEventListener) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onTerrainEvent_1) (cl-defgeneric jm_onTerrainEvent_1 (this p1)))
(cl-defmethod jm_onTerrainEvent_1 ((this TerrainEventListener) l_terrainEvent)
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list))
        (jm_add_1 (JR.lexicalField this 'f_list) l_terrainEvent))))

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this TerrainEventListener))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))
(JR.inheritStatics "TerrainEventListener" "TerrainEventListenerInterface")


(JR.classPackage "TerrainEventListener" "org.allbinary.game.terrain")

