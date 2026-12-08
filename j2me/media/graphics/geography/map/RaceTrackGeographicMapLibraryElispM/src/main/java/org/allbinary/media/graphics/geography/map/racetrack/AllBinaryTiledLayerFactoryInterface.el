;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass AllBinaryTiledLayerFactoryInterface (JObject)
  ())

(defun AllBinaryTiledLayerFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'AllBinaryTiledLayerFactoryInterface)))
    (AllBinaryTiledLayerFactoryInterface.jinit_0 this)
    this))

(defun AllBinaryTiledLayerFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this AllBinaryTiledLayerFactoryInterface) l_raceTrackInfo l_raceTrackData)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))

    
(unless (fboundp 'jm_getMiniInstance_1) (cl-defgeneric jm_getMiniInstance_1 (this p1)))
(cl-defmethod jm_getMiniInstance_1 ((this AllBinaryTiledLayerFactoryInterface) l_raceTrackData)
  (JR.throw (JR.newException "AbstractMethodError" "getMiniInstance")))


(JR.classPackage "AllBinaryTiledLayerFactoryInterface" "org.allbinary.media.graphics.geography.map.racetrack")

