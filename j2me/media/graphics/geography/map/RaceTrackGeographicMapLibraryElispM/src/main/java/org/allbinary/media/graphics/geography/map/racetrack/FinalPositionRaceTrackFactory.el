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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass FinalPositionRaceTrackFactory (JObject)
  ())

(defvar FinalPositionRaceTrackFactory.jcell_FIRST_POSITION :jnone)
(defun FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION ()
  (when (eq FinalPositionRaceTrackFactory.jcell_FIRST_POSITION :jnone) (setq FinalPositionRaceTrackFactory.jcell_FIRST_POSITION 0) (setq FinalPositionRaceTrackFactory.jcell_FIRST_POSITION 1))
  FinalPositionRaceTrackFactory.jcell_FIRST_POSITION)
(defun FinalPositionRaceTrackFactory.jset_FIRST_POSITION (value) (setq FinalPositionRaceTrackFactory.jcell_FIRST_POSITION value))
(gv-define-simple-setter FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION FinalPositionRaceTrackFactory.jset_FIRST_POSITION)

(defvar FinalPositionRaceTrackFactory.jcell_index :jnone)
(defun FinalPositionRaceTrackFactory.jstatic_index ()
  (when (eq FinalPositionRaceTrackFactory.jcell_index :jnone) (setq FinalPositionRaceTrackFactory.jcell_index 0) (setq FinalPositionRaceTrackFactory.jcell_index (FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION)))
  FinalPositionRaceTrackFactory.jcell_index)
(defun FinalPositionRaceTrackFactory.jset_index (value) (setq FinalPositionRaceTrackFactory.jcell_index value))
(gv-define-simple-setter FinalPositionRaceTrackFactory.jstatic_index FinalPositionRaceTrackFactory.jset_index)

    
(defun FinalPositionRaceTrackFactory.jnew_0 ()
  (let ((this (make-instance 'FinalPositionRaceTrackFactory)))
    (FinalPositionRaceTrackFactory.jinit_0 this)
    this))

(defun FinalPositionRaceTrackFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun FinalPositionRaceTrackFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (prog1 (FinalPositionRaceTrackFactory.jstatic_index) (setf (FinalPositionRaceTrackFactory.jstatic_index) (JR.i32 (+ (FinalPositionRaceTrackFactory.jstatic_index) 1))))))))

    
(defun FinalPositionRaceTrackFactory.jm_reset_0 ()
  (let ()
    (cl-block jreturn
        (setf (FinalPositionRaceTrackFactory.jstatic_index) (FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION)))))


(JR.classPackage "FinalPositionRaceTrackFactory" "org.allbinary.media.graphics.geography.map.racetrack")

