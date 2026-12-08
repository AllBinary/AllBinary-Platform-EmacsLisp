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
;;;; package org.allbinary.game.view

(defclass TileLayerPositionIntoViewPositionUtil (JObject)
  ())

(defun TileLayerPositionIntoViewPositionUtil.jnew_0 ()
  (let ((this (make-instance 'TileLayerPositionIntoViewPositionUtil)))
    (TileLayerPositionIntoViewPositionUtil.jinit_0 this)
    this))

(defun TileLayerPositionIntoViewPositionUtil.jinit_0 (this)
  this)

    
(defun TileLayerPositionIntoViewPositionUtil.jm_init_2 (l_gameCanvasInterface l_viewPosition)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface l_tiledLayer)
    (cl-block jreturn
        (setf l_geographicMapCompositeInterface (jm_getLayerManager_0 l_gameCanvasInterface))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (jm_setTiledLayer_1 l_viewPosition l_tiledLayer))))


(JR.classPackage "TileLayerPositionIntoViewPositionUtil" "org.allbinary.game.view")

