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
;;;; package org.allbinary.media.graphics.geography.map

(defclass TrackListenerInterface (JObject)
  ())

(defun TrackListenerInterface.jnew_0 ()
  (let ((this (make-instance 'TrackListenerInterface)))
    (TrackListenerInterface.jinit_0 this)
    this))

(defun TrackListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_finished_1) (cl-defgeneric jm_finished_1 (this p1)))
(cl-defmethod jm_finished_1 ((this TrackListenerInterface) l_layerInterface)
  (JR.throw (JR.newException "AbstractMethodError" "finished")))


(JR.classPackage "TrackListenerInterface" "org.allbinary.media.graphics.geography.map")

