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

(defclass GeographicMapCellPositionFactoryInterface (JObject)
  ())

(defun GeographicMapCellPositionFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionFactoryInterface)))
    (GeographicMapCellPositionFactoryInterface.jinit_0 this)
    this))

(defun GeographicMapCellPositionFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_7) (cl-defgeneric jm_getInstance_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_getInstance_7 ((this GeographicMapCellPositionFactoryInterface) l_geographicMapInterface l_i_column l_i_row l_columns l_rows l_width l_height)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "GeographicMapCellPositionFactoryInterface" "org.allbinary.media.graphics.geography.map")

