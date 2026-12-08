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
;;;; package org.allbinary.media.graphics.geography.map.racetrack.drop

(defclass RaceTrackAdjacentDropLayerFactory (JObject)
  ((f_list :initform nil)
   (f_basicArrayListUtil :initform nil)))

(defvar RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY :jnone)
(defun RaceTrackAdjacentDropLayerFactory.jstatic_DROP_LAYER_FACTORY ()
  (when (eq RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY :jnone) (setq RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY nil) (setq RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY (RaceTrackAdjacentDropLayerFactory.jnew_0)))
  RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY)
(defun RaceTrackAdjacentDropLayerFactory.jset_DROP_LAYER_FACTORY (value) (setq RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY value))
(gv-define-simple-setter RaceTrackAdjacentDropLayerFactory.jstatic_DROP_LAYER_FACTORY RaceTrackAdjacentDropLayerFactory.jset_DROP_LAYER_FACTORY)

    
(defun RaceTrackAdjacentDropLayerFactory.jnew_0 ()
  (let ((this (make-instance 'RaceTrackAdjacentDropLayerFactory)))
    (RaceTrackAdjacentDropLayerFactory.jinit_0 this)
    this))

(defun RaceTrackAdjacentDropLayerFactory.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this RaceTrackAdjacentDropLayerFactory))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list)))))

    
(defun RaceTrackAdjacentDropLayerFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RaceTrackAdjacentDropLayerFactory.jstatic_DROP_LAYER_FACTORY)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this RaceTrackAdjacentDropLayerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_list))))))

    
(unless (fboundp 'jm_getRandomInstance_0) (cl-defgeneric jm_getRandomInstance_0 (this)))
(cl-defmethod jm_getRandomInstance_0 ((this RaceTrackAdjacentDropLayerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRandom_1 (JR.lexicalField this 'f_basicArrayListUtil) (JR.lexicalField this 'f_list))))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this RaceTrackAdjacentDropLayerFactory) l_layerInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_list) l_layerInterfaceFactoryInterface))))


(JR.classPackage "RaceTrackAdjacentDropLayerFactory" "org.allbinary.media.graphics.geography.map.racetrack.drop")

