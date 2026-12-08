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
;;;; package org.allbinary.game.layer

(defclass TiledLayerUtil (JObject)
  ())

(defvar TiledLayerUtil.jcell_instance :jnone)
(defun TiledLayerUtil.jstatic_instance ()
  (when (eq TiledLayerUtil.jcell_instance :jnone) (setq TiledLayerUtil.jcell_instance nil) (setq TiledLayerUtil.jcell_instance (TiledLayerUtil.jnew_0)))
  TiledLayerUtil.jcell_instance)
(defun TiledLayerUtil.jset_instance (value) (setq TiledLayerUtil.jcell_instance value))
(gv-define-simple-setter TiledLayerUtil.jstatic_instance TiledLayerUtil.jset_instance)

(defun TiledLayerUtil.jnew_0 ()
  (let ((this (make-instance 'TiledLayerUtil)))
    (TiledLayerUtil.jinit_0 this)
    this))

(defun TiledLayerUtil.jinit_0 (this)
  this)

    
(defun TiledLayerUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TiledLayerUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_keepOnBorderdMapX_4) (cl-defgeneric jm_keepOnBorderdMapX_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_keepOnBorderdMapX_4 ((this TiledLayerUtil) l_terrainTiledLayer l_x l_width l_mapBorderBufferWidth)
  (let (l_newX l_maxRight)
    (cl-block jreturn
        (setf l_newX l_x)
        (setf l_maxRight (JR.i32 (- (JR.i32 (- (jm_getWidth_0 l_terrainTiledLayer) l_width)) l_mapBorderBufferWidth)))
        (if (> (JR.i32 (+ l_x l_width)) l_maxRight)
            (progn
            (setf l_newX l_maxRight)))
        (if (< l_x l_mapBorderBufferWidth)
            (progn
            (setf l_newX l_mapBorderBufferWidth)))
        (cl-return-from jreturn l_newX))))

    
(unless (fboundp 'jm_keepOnBorderdMapY_4) (cl-defgeneric jm_keepOnBorderdMapY_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_keepOnBorderdMapY_4 ((this TiledLayerUtil) l_terrainTiledLayer l_y l_height l_mapBorderBufferHeight)
  (let (l_newY l_maxBottom)
    (cl-block jreturn
        (setf l_newY l_y)
        (setf l_maxBottom (JR.i32 (- (JR.i32 (- (jm_getHeight_0 l_terrainTiledLayer) l_height)) l_mapBorderBufferHeight)))
        (if (> (JR.i32 (+ l_y l_height)) l_maxBottom)
            (progn
            (setf l_newY l_maxBottom)))
        (if (< l_y l_mapBorderBufferHeight)
            (progn
            (setf l_newY l_mapBorderBufferHeight)))
        (cl-return-from jreturn l_newY))))

    
(unless (fboundp 'jm_keepOnMapX_3) (cl-defgeneric jm_keepOnMapX_3 (this p1 p2 p3)))
(cl-defmethod jm_keepOnMapX_3 ((this TiledLayerUtil) l_terrainTiledLayer l_x l_width)
  (let (l_newX l_maxRight)
    (cl-block jreturn
        (setf l_newX l_x)
        (setf l_maxRight (JR.i32 (- (jm_getWidth_0 l_terrainTiledLayer) l_width)))
        (if (>= l_x l_maxRight)
            (progn
            (setf l_newX l_maxRight)))
        (if (< l_x 0)
            (progn
            (setf l_newX 0)))
        (cl-return-from jreturn l_newX))))

    
(unless (fboundp 'jm_keepOnMapY_3) (cl-defgeneric jm_keepOnMapY_3 (this p1 p2 p3)))
(cl-defmethod jm_keepOnMapY_3 ((this TiledLayerUtil) l_terrainTiledLayer l_y l_height)
  (let (l_newY l_maxBottom)
    (cl-block jreturn
        (setf l_newY l_y)
        (setf l_maxBottom (JR.i32 (- (jm_getHeight_0 l_terrainTiledLayer) l_height)))
        (if (>= l_y l_maxBottom)
            (progn
            (setf l_newY l_maxBottom)))
        (if (< l_y 0)
            (progn
            (setf l_newY 0)))
        (cl-return-from jreturn l_newY))))


(JR.classPackage "TiledLayerUtil" "org.allbinary.game.layer")

