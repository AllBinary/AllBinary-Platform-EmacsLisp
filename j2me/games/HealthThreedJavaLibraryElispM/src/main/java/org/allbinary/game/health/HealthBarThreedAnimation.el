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
;;;; package org.allbinary.game.health

(defclass HealthBarThreedAnimation (HealthBarAnimation)
  ((f_rectangle :initform nil)
   (f_basicColorFactory :initform nil)
   (f_object3dProcessor :initform nil)))

    
(defun HealthBarThreedAnimation.jnew_2 (l_layerInterface l_location)
  (let ((this (make-instance 'HealthBarThreedAnimation)))
    (HealthBarThreedAnimation.jinit_2 this l_layerInterface l_location)
    this))

(defun HealthBarThreedAnimation.jinit_2 (this l_layerInterface l_location)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HealthBarAnimation" 2 this l_layerInterface l_location)
    
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_object3dProcessor) (jm_getInstanceObject3dProcessor_0 (Object3dProcessorUtil.jm_getInstance_0))) nil)
        (setf (JR.lexicalField this 'f_basicColor) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_GREEN))
        (setf (JR.lexicalField this 'f_colorP) (jm_intValue_0 (JR.lexicalField this 'f_basicColor)))
        (setf (JR.lexicalField this 'f_rectangle) (Rectangle.jnew_5 0 0 1 1 (JR.lexicalField this 'f_basicColor)))
        (jm_setDoubleSidedEnabled_1 (JR.lexicalField this 'f_rectangle) t)
        (jm_setNormalsEnabled_1 (JR.lexicalField this 'f_rectangle) nil)
        (jm_setTexturesEnabled_1 (JR.lexicalField this 'f_rectangle) nil)))
  this)

    
(unless (fboundp 'jm_updateColor_0) (cl-defgeneric jm_updateColor_0 (this)))
(cl-defmethod jm_updateColor_0 ((this HealthBarThreedAnimation))
  (let (l_colorBufferList l_size l_index)
    (cl-block jreturn
        (setf l_colorBufferList (jm_getColor4BufferList_0 (jm_getVertices_0 (JR.lexicalField this 'f_rectangle))))
        (setf l_size (jm_size_0 l_colorBufferList))
        (progn
            (setf l_index l_size)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_set_2 l_colorBufferList l_index (JR.lexicalField this 'f_basicColor)))))))))

    
(unless (fboundp 'jm_updateSize_0) (cl-defgeneric jm_updateSize_0 (this)))
(cl-defmethod jm_updateSize_0 ((this HealthBarThreedAnimation))
  (let (l_number3dBufferList l_width l_height l_segsH l_segsW l_row l_col l_w l_h l_width5 l_height5 l_index)
    (cl-block jreturn
        (setf l_number3dBufferList (jm_getPointsOnFacesNumber3dBufferList_0 (jm_getVertices_0 (JR.lexicalField this 'f_rectangle))))
        (setf l_width (JR.lexicalField this 'f_x2))
        (setf l_height (JR.i32 (* (JR.lexicalField this 'f_thickness) 2)))
        (setf l_segsH 1)
        (setf l_segsW 1)
        (setf l_row 0)
        (setf l_col 0)
        (setf l_w (float (JR.idiv l_width l_segsW)))
        (setf l_h (float (JR.idiv l_height l_segsH)))
        (setf l_width5 (/ (float l_width) 2.0))
        (setf l_height5 (/ (float l_height) 2.0))
        (setf l_index 0)
        (progn
            (setf l_row 0)
            (cl-block jbreak (while (<= l_row l_segsH)
                (cl-block jcontinue
            (progn
                (setf l_col 0)
                (cl-block jbreak (while (<= l_col l_segsW)
                    (cl-block jcontinue
                (jm_set_4 l_number3dBufferList (prog1 l_index (setf l_index (JR.i32 (+ l_index 1)))) (- (* (float l_col) l_w) l_width5) (- (* (float l_row) l_h) l_height5) 0.0))
                    (setf l_col (JR.i32 (+ l_col 1)))))))
                (setf l_row (JR.i32 (+ l_row 1)))))))))

    
(unless (fboundp 'jm_onHealthChange_1) (cl-defgeneric jm_onHealthChange_1 (this p1)))
(cl-defmethod jm_onHealthChange_1 ((this HealthBarThreedAnimation) l_newX2)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote HealthBarAnimation) (function jm_onHealthChange_1) this l_newX2)
        (jm_updateColor_0 this)
        (jm_updateSize_0 this))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this HealthBarThreedAnimation) l_graphics l_x l_y l_z)
  (let (l_openGLESGraphics l_gl l_viewPosition l_positionNumber3d)
    (cl-block jreturn
        (setf l_openGLESGraphics l_graphics)
        (setf l_gl (jm_getGl10_0 l_openGLESGraphics))
        (setf l_viewPosition (jm_getViewPosition_0 (JR.lexicalField this 'f_allbinaryLayer)))
        (setf l_positionNumber3d (jm_getPosition_0 (JR.lexicalField this 'f_rectangle)))
        (setf (slot-value l_positionNumber3d 'f_x) (- (float (jm_getX_0 l_viewPosition))))
        (setf (slot-value l_positionNumber3d 'f_z) (- (float (jm_getY_0 l_viewPosition))))
        (setf (slot-value l_positionNumber3d 'f_y) (float (JR.i32 (+ (jm_getZ_0 l_viewPosition) (jm_getHeight_0 (JR.lexicalField this 'f_allbinaryLayer))))))
        (jm_drawObject_2 (JR.lexicalField this 'f_object3dProcessor) l_gl (JR.lexicalField this 'f_rectangle)))))
(JR.inheritStatics "HealthBarThreedAnimation" "HealthBarAnimation")


(JR.classPackage "HealthBarThreedAnimation" "org.allbinary.game.health")

