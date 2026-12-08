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
;;;; package org.allbinary.game.layer

(defclass AllBinaryTiledLayerFactory (JObject)
  ())

(JR.registerInterfaces (quote AllBinaryTiledLayerFactory) (quote (AllBinaryTiledLayerFactoryInterface )))

(defun AllBinaryTiledLayerFactory.jnew_0 ()
  (let ((this (make-instance 'AllBinaryTiledLayerFactory)))
    (AllBinaryTiledLayerFactory.jinit_0 this)
    this))

(defun AllBinaryTiledLayerFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this AllBinaryTiledLayerFactory) l_raceTrackInfo l_raceTrackData)
  (let (l_allbinaryTiledLayer l_tiledLayer)
    (cl-block jreturn
        (setf l_allbinaryTiledLayer nil)
        (setf l_tiledLayer (jm_getInstance_1 (TiledLayerFactory.jnew_0) l_raceTrackData))
        (setf l_allbinaryTiledLayer (AllBinaryJ2METiledLayer.jnew_4 (jm_getId_0 l_raceTrackData) l_tiledLayer (jm_getMapArray_0 l_raceTrackData) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))))
        (jm_setCells_1 l_allbinaryTiledLayer (jm_getMapArray_0 l_raceTrackData))
        (cl-return-from jreturn l_allbinaryTiledLayer))))

    
(unless (fboundp 'jm_getMiniInstance_1) (cl-defgeneric jm_getMiniInstance_1 (this p1)))
(cl-defmethod jm_getMiniInstance_1 ((this AllBinaryTiledLayerFactory) l_raceTrackData)
  (let (l_smallIntegerSingletonFactory l_tiledLayer l_allbinaryTiledLayer)
    (cl-block jreturn
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_tiledLayer (jm_getMiniInstance_1 (TiledLayerFactory.jnew_0) l_raceTrackData))
        (setf l_allbinaryTiledLayer (AllBinaryJ2METiledLayer.jnew_4 (jm_getAt_1 l_smallIntegerSingletonFactory (JR.i32 (+ (JR.i32 (+ (jm_intValue_0 (jm_getId_0 l_raceTrackData)) 100)) 1))) l_tiledLayer (jm_getMapArray_0 l_raceTrackData) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))))
        (jm_setCells_1 l_allbinaryTiledLayer (jm_getMapArray_0 l_raceTrackData))
        (cl-return-from jreturn l_allbinaryTiledLayer))))
(JR.inheritStatics "AllBinaryTiledLayerFactory" "AllBinaryTiledLayerFactoryInterface")


(JR.classPackage "AllBinaryTiledLayerFactory" "org.allbinary.game.layer")

