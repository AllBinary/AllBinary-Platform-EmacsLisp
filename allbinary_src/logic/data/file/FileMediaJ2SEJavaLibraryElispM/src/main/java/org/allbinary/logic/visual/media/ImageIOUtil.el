;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.visual.media

(defclass ImageIOUtil (JObject)
  ())

(defun ImageIOUtil.jnew_0 ()
  (let ((this (make-instance 'ImageIOUtil)))
    (ImageIOUtil.jinit_0 this)
    this))

(defun ImageIOUtil.jinit_0 (this)
  this)

    
(defun ImageIOUtil.jm_read_1 (l_file)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageIO.jm_read_1 (AbFileNativeUtil.jm_get_1 l_file))))))

    
(defun ImageIOUtil.jm_write_3 (l_renderedImage l_name l_file)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageIO.jm_write_3 l_renderedImage l_name (AbFileNativeUtil.jm_get_1 l_file))))))


(JR.classPackage "ImageIOUtil" "org.allbinary.logic.visual.media")

