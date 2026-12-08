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
;;;; package org.allbinary.image.gui

(defclass ImageJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_canvasStrings :initform nil)
   (f_isDrawn :initform nil)
   (f_bufferedImage :initform nil)))

    
(defun ImageJPanel.jnew_1 (l_bufferedImage)
  (let ((this (make-instance 'ImageJPanel)))
    (ImageJPanel.jinit_1 this l_bufferedImage)
    this))

(defun ImageJPanel.jinit_1 (this l_bufferedImage)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_canvasStrings) (CanvasStrings.jm_getInstance_0))
    (setf (slot-value this 'f_isDrawn) nil)
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_bufferedImage) l_bufferedImage)
        (jm_setSize_2 this (jm_getWidth_1 (JR.lexicalField this 'f_bufferedImage) nil) (jm_getHeight_1 (JR.lexicalField this 'f_bufferedImage) nil))))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this ImageJPanel) l_graphics)
  (let ()
    (cl-block jreturn
        (if (not (JR.lexicalField this 'f_isDrawn))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_PAINT))
            (jm_drawImage_6 l_graphics (JR.lexicalField this 'f_bufferedImage) 0 0 (jm_getWidth_1 (JR.lexicalField this 'f_bufferedImage) nil) (jm_getHeight_1 (JR.lexicalField this 'f_bufferedImage) nil) nil)
            (setf (JR.lexicalField this 'f_isDrawn) t))))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ImageJPanel))
  (let (l_layout)
    (cl-block jreturn
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 400 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_layout (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 300 (Short.jstatic_MAX_VALUE))))))
(JR.inheritStatics "ImageJPanel" "JPanel")


(JR.classPackage "ImageJPanel" "org.allbinary.image.gui")

