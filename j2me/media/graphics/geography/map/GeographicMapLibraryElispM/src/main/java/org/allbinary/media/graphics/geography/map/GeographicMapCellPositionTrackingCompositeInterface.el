;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.graphics.geography.map

(defclass GeographicMapCellPositionTrackingCompositeInterface (JObject)
  ())

(defun GeographicMapCellPositionTrackingCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionTrackingCompositeInterface)))
    (GeographicMapCellPositionTrackingCompositeInterface.jinit_0 this)
    this))

(defun GeographicMapCellPositionTrackingCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getGeographicMapCellPositionTracking_0) (cl-defgeneric jm_getGeographicMapCellPositionTracking_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionTracking_0 ((this GeographicMapCellPositionTrackingCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGeographicMapCellPositionTracking")))


(JR.classPackage "GeographicMapCellPositionTrackingCompositeInterface" "org.allbinary.media.graphics.geography.map")

