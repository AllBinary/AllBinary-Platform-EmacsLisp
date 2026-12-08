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
;;;; package org.allbinary.graphics.pipeline

(defclass GraphicsPipeline (BasicGraphicsPipeline)
  ())

    
(defun GraphicsPipeline.jnew_1 (l_points)
  (let ((this (make-instance 'GraphicsPipeline)))
    (GraphicsPipeline.jinit_1 this l_points)
    this))

(defun GraphicsPipeline.jinit_1 (this l_points)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicGraphicsPipeline" 1 this l_points) nil)))
  this)

    
(unless (fboundp 'jm_rotateTheta_1) (cl-defgeneric jm_rotateTheta_1 (this p1)))
(cl-defmethod jm_rotateTheta_1 ((this GraphicsPipeline) l_aTheta)
  (let (l_newVector l_size l_secondPoint l_secondX l_secondY l_point l_index)
    (cl-block jreturn
        (setf l_newVector (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_pointBasicArrayList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_secondPoint (jm_get_1 (JR.lexicalField this 'f_pointBasicArrayList) l_index))
            (setf l_secondX (- (* (float (jm_getX_0 l_secondPoint)) (cos l_aTheta)) (* (float (jm_getY_0 l_secondPoint)) (sin l_aTheta))))
            (setf l_secondY (+ (* (float (jm_getX_0 l_secondPoint)) (sin l_aTheta)) (* (float (jm_getY_0 l_secondPoint)) (cos l_aTheta))))
            (setf l_point (jm_createXY_2 (PointFactory.jm_getInstance_0) (JR.i32 l_secondX) (JR.i32 l_secondY)))
            (jm_add_1 l_newVector l_point))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_pointBasicArrayList) l_newVector))))
(JR.inheritStatics "GraphicsPipeline" "BasicGraphicsPipeline")


(JR.classPackage "GraphicsPipeline" "org.allbinary.graphics.pipeline")

