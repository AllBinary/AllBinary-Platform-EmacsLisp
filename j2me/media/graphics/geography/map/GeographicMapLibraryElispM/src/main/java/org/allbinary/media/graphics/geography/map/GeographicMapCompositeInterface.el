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

(defclass GeographicMapCompositeInterface (JObject)
  ())

(defun GeographicMapCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCompositeInterface)))
    (GeographicMapCompositeInterface.jinit_0 this)
    this))

(defun GeographicMapCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_geographicMapCellTypeArray_0) (cl-defgeneric jm_geographicMapCellTypeArray_0 (this)))
(cl-defmethod jm_geographicMapCellTypeArray_0 ((this GeographicMapCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "geographicMapCellTypeArray")))

    
(unless (fboundp 'jm_getGeographicMapInterface_0) (cl-defgeneric jm_getGeographicMapInterface_0 (this)))
(cl-defmethod jm_getGeographicMapInterface_0 ((this GeographicMapCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGeographicMapInterface")))

    
(unless (fboundp 'jm_setGeographicMapInterface_1) (cl-defgeneric jm_setGeographicMapInterface_1 (this p1)))
(cl-defmethod jm_setGeographicMapInterface_1 ((this GeographicMapCompositeInterface) l_geographicMapInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setGeographicMapInterface")))


(JR.classPackage "GeographicMapCompositeInterface" "org.allbinary.media.graphics.geography.map")

