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

(defclass TileLayerPositionIntoViewPosition (ViewPosition)
  ((f_tiledLayer :initform nil)))

    
(defun TileLayerPositionIntoViewPosition.jnew_0 ()
  (let ((this (make-instance 'TileLayerPositionIntoViewPosition)))
    (TileLayerPositionIntoViewPosition.jinit_0 this)
    this))

(defun TileLayerPositionIntoViewPosition.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ViewPosition" 3 this 0 0 0)
    (setf (slot-value this 'f_tiledLayer) (NullLayer.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this TileLayerPositionIntoViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.superCall (quote ViewPosition) (function jm_getX_0) this) (jm_getXP_0 (JR.lexicalField this 'f_tiledLayer))))))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this TileLayerPositionIntoViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.superCall (quote ViewPosition) (function jm_getY_0) this) (jm_getYP_0 (JR.lexicalField this 'f_tiledLayer))))))))

    
(unless (fboundp 'jm_getZ_0) (cl-defgeneric jm_getZ_0 (this)))
(cl-defmethod jm_getZ_0 ((this TileLayerPositionIntoViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- (JR.superCall (quote ViewPosition) (function jm_getZ_0) this) (jm_getZP_0 (JR.lexicalField this 'f_tiledLayer))))))))

    
(unless (fboundp 'jm_setTiledLayer_1) (cl-defgeneric jm_setTiledLayer_1 (this p1)))
(cl-defmethod jm_setTiledLayer_1 ((this TileLayerPositionIntoViewPosition) l_tiledLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tiledLayer) l_tiledLayer))))
(JR.inheritStatics "TileLayerPositionIntoViewPosition" "ViewPosition")


(JR.classPackage "TileLayerPositionIntoViewPosition" "org.allbinary.game.view")

