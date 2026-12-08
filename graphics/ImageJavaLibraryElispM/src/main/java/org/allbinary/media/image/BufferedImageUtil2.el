;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.image

(defclass BufferedImageUtil2 (JObject)
  ((f_imageUtil :initform nil)))

(defvar BufferedImageUtil2.jcell_instance :jnone)
(defun BufferedImageUtil2.jstatic_instance ()
  (when (eq BufferedImageUtil2.jcell_instance :jnone) (setq BufferedImageUtil2.jcell_instance nil) (setq BufferedImageUtil2.jcell_instance (BufferedImageUtil2.jnew_0)))
  BufferedImageUtil2.jcell_instance)
(defun BufferedImageUtil2.jset_instance (value) (setq BufferedImageUtil2.jcell_instance value))
(gv-define-simple-setter BufferedImageUtil2.jstatic_instance BufferedImageUtil2.jset_instance)

(defun BufferedImageUtil2.jnew_0 ()
  (let ((this (make-instance 'BufferedImageUtil2)))
    (BufferedImageUtil2.jinit_0 this)
    this))

(defun BufferedImageUtil2.jinit_0 (this)
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
  this)

    
(defun BufferedImageUtil2.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BufferedImageUtil2.jstatic_instance)))))

    
(unless (fboundp 'jm_createSpriteImage_1) (cl-defgeneric jm_createSpriteImage_1 (this p1)))
(cl-defmethod jm_createSpriteImage_1 ((this BufferedImageUtil2) l_bufferedImageArray)
  (let (l_columns l_max l_rows l_bufferedImage l_g l_columnIndex l_rowIndex l_index)
    (cl-block jreturn
        (setf l_columns (length l_bufferedImageArray))
        (setf l_max l_columns)
        (setf l_rows 0)
        (if (< (length l_bufferedImageArray) l_columns)
            (progn
            (setf l_columns (length l_bufferedImageArray))))
        (setf l_rows (JR.idiv (length l_bufferedImageArray) l_columns))
        (if (/= (JR.rem (length l_bufferedImageArray) l_columns) 0)
            (progn
            (setf l_rows (JR.i32 (+ l_rows 1)))))
        (setf l_bufferedImage (jm_create_2 (JR.lexicalField this 'f_imageUtil) (JR.i32 (* (jm_getWidth_1 (aref l_bufferedImageArray 0) nil) l_columns)) (JR.i32 (* (jm_getHeight_1 (aref l_bufferedImageArray 0) nil) l_rows))))
        (setf l_g (jm_createGraphics_0 l_bufferedImage))
        (setf l_columnIndex 0)
        (setf l_rowIndex 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_bufferedImageArray))
                (cl-block jcontinue
            (if (and (/= (JR.idiv l_index l_max) 0) (= (JR.rem l_index l_max) 0))
                (progn
                (setf l_rowIndex (JR.i32 (+ l_rowIndex 1)))
                (setf l_columnIndex 0)))
            (jm_drawImage_6 l_g (aref l_bufferedImageArray l_index) (JR.i32 (* (jm_getWidth_1 (aref l_bufferedImageArray l_index) nil) l_columnIndex)) (JR.i32 (* (jm_getHeight_1 (aref l_bufferedImageArray l_index) nil) l_rowIndex)) (jm_getWidth_1 (aref l_bufferedImageArray l_index) nil) (jm_getHeight_1 (aref l_bufferedImageArray l_index) nil) nil)
            (setf l_columnIndex (JR.i32 (+ l_columnIndex 1))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_dispose_0 l_g)
        (cl-return-from jreturn l_bufferedImage))))


(JR.classPackage "BufferedImageUtil2" "org.allbinary.media.image")

