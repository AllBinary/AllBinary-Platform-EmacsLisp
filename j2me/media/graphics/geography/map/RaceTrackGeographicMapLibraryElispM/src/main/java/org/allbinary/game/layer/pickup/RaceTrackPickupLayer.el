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
;;;; package org.allbinary.game.layer.pickup

(defclass RaceTrackPickupLayer (PickupLayer)
  ((f_viewPositionEventHandler :initform nil)))

(defvar RaceTrackPickupLayer.jcell_NAME :jnone)
(defun RaceTrackPickupLayer.jstatic_NAME ()
  (when (eq RaceTrackPickupLayer.jcell_NAME :jnone) (setq RaceTrackPickupLayer.jcell_NAME nil) (setq RaceTrackPickupLayer.jcell_NAME "RaceTrackPickupLayer"))
  RaceTrackPickupLayer.jcell_NAME)
(defun RaceTrackPickupLayer.jset_NAME (value) (setq RaceTrackPickupLayer.jcell_NAME value))
(gv-define-simple-setter RaceTrackPickupLayer.jstatic_NAME RaceTrackPickupLayer.jset_NAME)

    
(defun RaceTrackPickupLayer.jnew_0 ()
  (let ((this (make-instance 'RaceTrackPickupLayer)))
    (RaceTrackPickupLayer.jinit_0 this)
    this))

(defun RaceTrackPickupLayer.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PickupLayer" 7 this (RaceTrackPickupLayer.jstatic_NAME) (RemoteInfo.jstatic_REMOTE_INFO) 0 (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 0 0) (TileLayerPositionIntoViewPosition.jnew_0))
    (setf (slot-value this 'f_viewPositionEventHandler) (ViewPositionEventHandler.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_setTiledLayer_1) (cl-defgeneric jm_setTiledLayer_1 (this p1)))
(cl-defmethod jm_setTiledLayer_1 ((this RaceTrackPickupLayer) l_tiledLayer)
  (let (l_viewPosition)
    (cl-block jreturn
        (setf l_viewPosition (jm_getViewPosition_0 this))
        (jm_setTiledLayer_1 l_viewPosition l_tiledLayer)
        (jm_addListener_1 (JR.lexicalField this 'f_viewPositionEventHandler) this))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this RaceTrackPickupLayer) l_destroyed)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote PickupLayer) (function jm_setDestroyed_1) this l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeListener_1 (JR.lexicalField this 'f_viewPositionEventHandler) this))))))
(JR.inheritStatics "RaceTrackPickupLayer" "PickupLayer")


(JR.classPackage "RaceTrackPickupLayer" "org.allbinary.game.layer.pickup")

