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

(defclass StaticTileLayerIntoPositionViewPosition (ViewPosition)
  ())

(defvar StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer :jnone)
(defun StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer ()
  (when (eq StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer :jnone) (setq StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer nil) (setq StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer (NullLayer.jm_getInstance_0)))
  StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer)
(defun StaticTileLayerIntoPositionViewPosition.jset_tiledLayer (value) (setq StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer value))
(gv-define-simple-setter StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer StaticTileLayerIntoPositionViewPosition.jset_tiledLayer)

(defvar StaticTileLayerIntoPositionViewPosition.jcell_layer :jnone)
(defun StaticTileLayerIntoPositionViewPosition.jstatic_layer ()
  (when (eq StaticTileLayerIntoPositionViewPosition.jcell_layer :jnone) (setq StaticTileLayerIntoPositionViewPosition.jcell_layer nil) (setq StaticTileLayerIntoPositionViewPosition.jcell_layer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)))
  StaticTileLayerIntoPositionViewPosition.jcell_layer)
(defun StaticTileLayerIntoPositionViewPosition.jset_layer (value) (setq StaticTileLayerIntoPositionViewPosition.jcell_layer value))
(gv-define-simple-setter StaticTileLayerIntoPositionViewPosition.jstatic_layer StaticTileLayerIntoPositionViewPosition.jset_layer)

    
(defun StaticTileLayerIntoPositionViewPosition.jnew_0 ()
  (let ((this (make-instance 'StaticTileLayerIntoPositionViewPosition)))
    (StaticTileLayerIntoPositionViewPosition.jinit_0 this)
    this))

(defun StaticTileLayerIntoPositionViewPosition.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ViewPosition" 3 this 0 0 0) nil)))
  this)

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this StaticTileLayerIntoPositionViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.superCall (quote ViewPosition) (function jm_getX_0) this) (jm_getXP_0 (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer))))))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this StaticTileLayerIntoPositionViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.superCall (quote ViewPosition) (function jm_getY_0) this) (jm_getYP_0 (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer))))))))

    
(unless (fboundp 'jm_getZ_0) (cl-defgeneric jm_getZ_0 (this)))
(cl-defmethod jm_getZ_0 ((this StaticTileLayerIntoPositionViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.superCall (quote ViewPosition) (function jm_getZ_0) this) (jm_getZP_0 (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer))))))))

    
(defun StaticTileLayerIntoPositionViewPosition.jm_setTiledLayer_1 (l_tiledLayer)
  (let ()
    (cl-block jreturn
        (setf (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer) l_tiledLayer))))
(JR.inheritStatics "StaticTileLayerIntoPositionViewPosition" "ViewPosition")


(JR.classPackage "StaticTileLayerIntoPositionViewPosition" "org.allbinary.game.view")

