;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.input

(defclass LayerPositionFinderInterface (JObject)
  ())

(defun LayerPositionFinderInterface.jnew_0 ()
  (let ((this (make-instance 'LayerPositionFinderInterface)))
    (LayerPositionFinderInterface.jinit_0 this)
    this))

(defun LayerPositionFinderInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLayerInterface_1) (cl-defgeneric jm_getLayerInterface_1 (this p1)))
(cl-defmethod jm_getLayerInterface_1 ((this LayerPositionFinderInterface) l_geographicMapCellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "getLayerInterface")))


(JR.classPackage "LayerPositionFinderInterface" "org.allbinary.game.input")

