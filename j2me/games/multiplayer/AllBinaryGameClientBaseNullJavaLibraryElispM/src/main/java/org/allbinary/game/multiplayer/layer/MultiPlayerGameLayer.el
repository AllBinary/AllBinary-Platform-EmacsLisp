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
;;;; package org.allbinary.game.multiplayer.layer

(defclass MultiPlayerGameLayer (CollidableDestroyableDamageableLayer)
  ())

(JR.registerInterfaces (quote MultiPlayerGameLayer) (quote (MultiPlayerGameLayerInterface )))

    
(defun MultiPlayerGameLayer.jnew_5 (l_remoteInfo l_groupInterface l_name l_layerInfo l_viewPosition)
  (let ((this (make-instance 'MultiPlayerGameLayer)))
    (MultiPlayerGameLayer.jinit_5 this l_remoteInfo l_groupInterface l_name l_layerInfo l_viewPosition)
    this))

(defun MultiPlayerGameLayer.jinit_5 (this l_remoteInfo l_groupInterface l_name l_layerInfo l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableDestroyableDamageableLayer" 4 this l_groupInterface l_name l_layerInfo l_viewPosition) nil)))
  this)

    
(unless (fboundp 'jm_getMultiplayerBehavior_0) (cl-defgeneric jm_getMultiplayerBehavior_0 (this)))
(cl-defmethod jm_getMultiplayerBehavior_0 ((this MultiPlayerGameLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MultiplayerBehavior.jstatic_NULL_MULTIPLAYER_BEHAVIOR)))))

    
(unless (fboundp 'jm_setPingInfo_1) (cl-defgeneric jm_setPingInfo_1 (this p1)))
(cl-defmethod jm_setPingInfo_1 ((this MultiPlayerGameLayer) l_show)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setFiring_1) (cl-defgeneric jm_setFiring_1 (this p1)))
(cl-defmethod jm_setFiring_1 ((this MultiPlayerGameLayer) l_firing)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getFiring_0) (cl-defgeneric jm_getFiring_0 (this)))
(cl-defmethod jm_getFiring_0 ((this MultiPlayerGameLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))
(JR.inheritStatics "MultiPlayerGameLayer" "CollidableDestroyableDamageableLayer")
(JR.inheritStatics "MultiPlayerGameLayer" "MultiPlayerGameLayerInterface")


(JR.classPackage "MultiPlayerGameLayer" "org.allbinary.game.multiplayer.layer")

