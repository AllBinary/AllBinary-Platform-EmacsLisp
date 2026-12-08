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

(defclass RaceTrackGameFeature (GameFeature)
  ())

(defvar RaceTrackGameFeature.jcell_MINI_MAP :jnone)
(defun RaceTrackGameFeature.jstatic_MINI_MAP ()
  (when (eq RaceTrackGameFeature.jcell_MINI_MAP :jnone) (setq RaceTrackGameFeature.jcell_MINI_MAP nil) (setq RaceTrackGameFeature.jcell_MINI_MAP (RaceTrackGameFeature.jnew_1 "Mini Map")))
  RaceTrackGameFeature.jcell_MINI_MAP)
(defun RaceTrackGameFeature.jset_MINI_MAP (value) (setq RaceTrackGameFeature.jcell_MINI_MAP value))
(gv-define-simple-setter RaceTrackGameFeature.jstatic_MINI_MAP RaceTrackGameFeature.jset_MINI_MAP)

(defvar RaceTrackGameFeature.jcell_AUTO_FINISH_AI :jnone)
(defun RaceTrackGameFeature.jstatic_AUTO_FINISH_AI ()
  (when (eq RaceTrackGameFeature.jcell_AUTO_FINISH_AI :jnone) (setq RaceTrackGameFeature.jcell_AUTO_FINISH_AI nil) (setq RaceTrackGameFeature.jcell_AUTO_FINISH_AI (RaceTrackGameFeature.jnew_1 "Auto Finish AI")))
  RaceTrackGameFeature.jcell_AUTO_FINISH_AI)
(defun RaceTrackGameFeature.jset_AUTO_FINISH_AI (value) (setq RaceTrackGameFeature.jcell_AUTO_FINISH_AI value))
(gv-define-simple-setter RaceTrackGameFeature.jstatic_AUTO_FINISH_AI RaceTrackGameFeature.jset_AUTO_FINISH_AI)

    
(defun RaceTrackGameFeature.jnew_1 (l_name)
  (let ((this (make-instance 'RaceTrackGameFeature)))
    (RaceTrackGameFeature.jinit_1 this l_name)
    this))

(defun RaceTrackGameFeature.jinit_1 (this l_name)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameFeature" 1 this l_name) nil)))
  this)
(JR.inheritStatics "RaceTrackGameFeature" "GameFeature")


(JR.classPackage "RaceTrackGameFeature" "org.allbinary.media.graphics.geography.map.racetrack")

