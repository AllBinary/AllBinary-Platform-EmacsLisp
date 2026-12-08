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
;;;; package org.allbinary.input.automation.module.game

(defclass GraphicsAnalysisUtil (JObject)
  ())

(defvar GraphicsAnalysisUtil.jcell_MAX :jnone)
(defun GraphicsAnalysisUtil.jstatic_MAX ()
  (when (eq GraphicsAnalysisUtil.jcell_MAX :jnone) (setq GraphicsAnalysisUtil.jcell_MAX 0) (setq GraphicsAnalysisUtil.jcell_MAX 122))
  GraphicsAnalysisUtil.jcell_MAX)
(defun GraphicsAnalysisUtil.jset_MAX (value) (setq GraphicsAnalysisUtil.jcell_MAX value))
(gv-define-simple-setter GraphicsAnalysisUtil.jstatic_MAX GraphicsAnalysisUtil.jset_MAX)

    
(defun GraphicsAnalysisUtil.jnew_0 ()
  (let ((this (make-instance 'GraphicsAnalysisUtil)))
    (GraphicsAnalysisUtil.jinit_0 this)
    this))

(defun GraphicsAnalysisUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun GraphicsAnalysisUtil.jm_getNominator_4 (l_bufferedImage l_min_x l_max_x l_y)
  (let (l_colorInteger l_automaticCacheInterface l_colorCacheable l_color l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_intValue_0 l_max_x))
            (cl-block jbreak (while (> l_index (jm_intValue_0 l_min_x))
                (cl-block jcontinue
            (setf l_colorInteger (JR.str (jm_getRGB_2 l_bufferedImage l_index (jm_intValue_0 l_y))))
            (setf l_automaticCacheInterface (ColorCacheFactory.jm_getInstance_0))
            (setf l_colorCacheable (jm_get_1 l_automaticCacheInterface l_colorInteger))
            (setf l_color (jm_getColor_0 l_colorCacheable))
            (if (and (and (< (jm_getRed_0 l_color) (GraphicsAnalysisUtil.jstatic_MAX)) (< (jm_getGreen_0 l_color) (GraphicsAnalysisUtil.jstatic_MAX))) (< (jm_getBlue_0 l_color) (GraphicsAnalysisUtil.jstatic_MAX)))
                (progn
                nil)
                (progn
                (cl-return-from jreturn (float (JR.i32 (- l_index (jm_intValue_0 l_min_x))))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn 0.0))))


(JR.classPackage "GraphicsAnalysisUtil" "org.allbinary.input.automation.module.game")

