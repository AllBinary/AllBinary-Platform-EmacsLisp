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
;;;; package org.allbinary.game.layer.geographic.map

(defclass ImageMiniMapLayer (MiniMapLayer)
  ((f_image :initform nil)
   (f_anchor :initform 0)))

    
(defun ImageMiniMapLayer.jnew_2 (l_geographicMapInterface l_viewPosition)
  (let ((this (make-instance 'ImageMiniMapLayer)))
    (ImageMiniMapLayer.jinit_2 this l_geographicMapInterface l_viewPosition)
    this))

(defun ImageMiniMapLayer.jinit_2 (this l_geographicMapInterface l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MiniMapLayer" 2 this l_geographicMapInterface l_viewPosition)
    (setf (slot-value this 'f_image) (NullImage.jstatic_NULL_IMAGE))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT)) nil)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ImageMiniMapLayer))
  (let (l_aWidth l_aHeight)
    (cl-block jreturn
        (setf l_aWidth (jm_getWidth_0 (JR.lexicalField this 'f_allBinaryTiledLayer)))
        (setf l_aHeight (jm_getHeight_0 (JR.lexicalField this 'f_allBinaryTiledLayer)))
        (setf (JR.lexicalField this 'f_image) (PaintableToImageUtil.jm_getImage_3 (JR.lexicalField this 'f_allBinaryTiledLayer) l_aWidth l_aHeight)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this ImageMiniMapLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_drawImage_4 l_graphics (JR.lexicalField this 'f_image) (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y) (JR.lexicalField this 'f_anchor))
        (jm_paintDots_1 this l_graphics)))))
(JR.inheritStatics "ImageMiniMapLayer" "MiniMapLayer")


(JR.classPackage "ImageMiniMapLayer" "org.allbinary.game.layer.geographic.map")

