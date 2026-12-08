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
;;;; package org.allbinary.media.image

(defclass ImageUnifierUtil (JObject)
  ((f_logUtil :initform nil)
   (f_imageUtil :initform nil)))

(defvar ImageUnifierUtil.jcell_instance :jnone)
(defun ImageUnifierUtil.jstatic_instance ()
  (when (eq ImageUnifierUtil.jcell_instance :jnone) (setq ImageUnifierUtil.jcell_instance nil) (setq ImageUnifierUtil.jcell_instance (ImageUnifierUtil.jnew_0)))
  ImageUnifierUtil.jcell_instance)
(defun ImageUnifierUtil.jset_instance (value) (setq ImageUnifierUtil.jcell_instance value))
(gv-define-simple-setter ImageUnifierUtil.jstatic_instance ImageUnifierUtil.jset_instance)

    
(defun ImageUnifierUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageUnifierUtil.jstatic_instance)))))

    
(defun ImageUnifierUtil.jnew_0 ()
  (let ((this (make-instance 'ImageUnifierUtil)))
    (ImageUnifierUtil.jinit_0 this)
    this))

(defun ImageUnifierUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getDefaultConfiguration_0) (cl-defgeneric jm_getDefaultConfiguration_0 (this)))
(cl-defmethod jm_getDefaultConfiguration_0 ((this ImageUnifierUtil))
  (let (l_ge l_gd)
    (cl-block jreturn
        (setf l_ge (GraphicsEnvironment.jm_getLocalGraphicsEnvironment_0))
        (setf l_gd (jm_getDefaultScreenDevice_0 l_ge))
        (cl-return-from jreturn (jm_getDefaultConfiguration_0 l_gd)))))

    
(unless (fboundp 'jm_getImage_2) (cl-defgeneric jm_getImage_2 (this p1 p2)))
(cl-defmethod jm_getImage_2 ((this ImageUnifierUtil) l_bufferedImageArray l_imageUnifierProperties)
  (let (l_newBufferedImage l_commonLabels l_g l_columnIndex l_rowIndex l_x l_y l_totalColumnsMinusOne l_index)
    (cl-block jreturn
        (setf l_newBufferedImage (jm_create_2 (JR.lexicalField this 'f_imageUtil) (jm_getWidth_0 l_imageUnifierProperties) (jm_getHeight_0 l_imageUnifierProperties)))
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat "Setting Image - " (slot-value l_commonLabels 'f_WIDTH_LABEL)) (JR.str (jm_getWidth_0 l_newBufferedImage))) (slot-value l_commonLabels 'f_HEIGHT_LABEL)) (JR.str (jm_getHeight_0 l_newBufferedImage))) this "getImage")
        (setf l_g (jm_createGraphics_0 l_newBufferedImage))
        (setf l_columnIndex 0)
        (setf l_rowIndex 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_bufferedImageArray))
                (cl-block jcontinue
            (setf l_x (JR.i32 (* (jm_intValue_0 (jm_getWidth_0 (jm_getImageUnifierCell_0 l_imageUnifierProperties))) (prog1 l_columnIndex (setf l_columnIndex (JR.i32 (+ l_columnIndex 1)))))))
            (setf l_y (JR.i32 (* (jm_intValue_0 (jm_getHeight_0 (jm_getImageUnifierCell_0 l_imageUnifierProperties))) l_rowIndex)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "Adding Image: " (JR.str l_index)) " x: ") (JR.str l_x)) " y: ") (JR.str l_y)) this "getImage")
            (jm_drawImage_6 l_g (aref l_bufferedImageArray l_index) l_x l_y (jm_intValue_0 (jm_getWidth_0 (jm_getImageUnifierCell_0 l_imageUnifierProperties))) (jm_intValue_0 (jm_getHeight_0 (jm_getImageUnifierCell_0 l_imageUnifierProperties))) nil)
            (setf l_totalColumnsMinusOne (JR.i32 (- (jm_intValue_0 (jm_getColumns_0 l_imageUnifierProperties)) 1)))
            (if (> l_columnIndex l_totalColumnsMinusOne)
                (progn
                (setf l_rowIndex (JR.i32 (+ l_rowIndex 1)))
                (setf l_columnIndex 0))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_dispose_0 l_g)
        (cl-return-from jreturn l_newBufferedImage))))


(JR.classPackage "ImageUnifierUtil" "org.allbinary.media.image")

