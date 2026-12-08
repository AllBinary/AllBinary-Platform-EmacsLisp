;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.view

(defclass StaticTileLayerViewPositionFactory (JObject)
  ())

(JR.registerInterfaces (quote StaticTileLayerViewPositionFactory) (quote (ViewPositionFactoryInterface )))

(defun StaticTileLayerViewPositionFactory.jnew_0 ()
  (let ((this (make-instance 'StaticTileLayerViewPositionFactory)))
    (StaticTileLayerViewPositionFactory.jinit_0 this)
    this))

(defun StaticTileLayerViewPositionFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this StaticTileLayerViewPositionFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StaticTileLayerIntoPositionViewPosition.jnew_0)))))
(JR.inheritStatics "StaticTileLayerViewPositionFactory" "ViewPositionFactoryInterface")


(JR.classPackage "StaticTileLayerViewPositionFactory" "org.allbinary.game.view")

