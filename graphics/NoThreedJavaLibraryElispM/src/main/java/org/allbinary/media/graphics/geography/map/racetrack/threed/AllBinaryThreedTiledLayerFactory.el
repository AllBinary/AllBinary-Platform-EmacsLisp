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
;;;; package org.allbinary.media.graphics.geography.map.racetrack.threed

(defclass AllBinaryThreedTiledLayerFactory (JObject)
  ())

(defvar AllBinaryThreedTiledLayerFactory.jcell_instance :jnone)
(defun AllBinaryThreedTiledLayerFactory.jstatic_instance ()
  (when (eq AllBinaryThreedTiledLayerFactory.jcell_instance :jnone) (setq AllBinaryThreedTiledLayerFactory.jcell_instance nil) (setq AllBinaryThreedTiledLayerFactory.jcell_instance (AllBinaryThreedTiledLayerFactory.jnew_0)))
  AllBinaryThreedTiledLayerFactory.jcell_instance)
(defun AllBinaryThreedTiledLayerFactory.jset_instance (value) (setq AllBinaryThreedTiledLayerFactory.jcell_instance value))
(gv-define-simple-setter AllBinaryThreedTiledLayerFactory.jstatic_instance AllBinaryThreedTiledLayerFactory.jset_instance)

(defun AllBinaryThreedTiledLayerFactory.jnew_0 ()
  (let ((this (make-instance 'AllBinaryThreedTiledLayerFactory)))
    (AllBinaryThreedTiledLayerFactory.jinit_0 this)
    this))

(defun AllBinaryThreedTiledLayerFactory.jinit_0 (this)
  this)

    
(defun AllBinaryThreedTiledLayerFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryThreedTiledLayerFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this AllBinaryThreedTiledLayerFactory) l_raceTrackInfo l_raceTrackData)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "No Threed")))))


(JR.classPackage "AllBinaryThreedTiledLayerFactory" "org.allbinary.media.graphics.geography.map.racetrack.threed")

