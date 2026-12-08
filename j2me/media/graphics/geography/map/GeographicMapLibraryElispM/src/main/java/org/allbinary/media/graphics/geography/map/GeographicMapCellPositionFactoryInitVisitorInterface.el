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

(defclass GeographicMapCellPositionFactoryInitVisitorInterface (JObject)
  ())

(defun GeographicMapCellPositionFactoryInitVisitorInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionFactoryInitVisitorInterface)))
    (GeographicMapCellPositionFactoryInitVisitorInterface.jinit_0 this)
    this))

(defun GeographicMapCellPositionFactoryInitVisitorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this GeographicMapCellPositionFactoryInitVisitorInterface) l_tiledLayer l_cellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "visit")))


(JR.classPackage "GeographicMapCellPositionFactoryInitVisitorInterface" "org.allbinary.media.graphics.geography.map")

