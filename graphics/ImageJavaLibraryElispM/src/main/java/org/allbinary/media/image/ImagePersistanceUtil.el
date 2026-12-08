;;; -*- lexical-binding: t; -*-
;;;; 
;;;; To change this license header, choose License Headers in Project Properties. 
;;;; To change this template file, choose Tools | Templates 
;;;; and open the template in the editor.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.image

(defclass ImagePersistanceUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(defvar ImagePersistanceUtil.jcell_instance :jnone)
(defun ImagePersistanceUtil.jstatic_instance ()
  (when (eq ImagePersistanceUtil.jcell_instance :jnone) (setq ImagePersistanceUtil.jcell_instance nil) (setq ImagePersistanceUtil.jcell_instance (ImagePersistanceUtil.jnew_0)))
  ImagePersistanceUtil.jcell_instance)
(defun ImagePersistanceUtil.jset_instance (value) (setq ImagePersistanceUtil.jcell_instance value))
(gv-define-simple-setter ImagePersistanceUtil.jstatic_instance ImagePersistanceUtil.jset_instance)

(defun ImagePersistanceUtil.jnew_0 ()
  (let ((this (make-instance 'ImagePersistanceUtil)))
    (ImagePersistanceUtil.jinit_0 this)
    this))

(defun ImagePersistanceUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(defun ImagePersistanceUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImagePersistanceUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_saveWithBatik_2) (cl-defgeneric jm_saveWithBatik_2 (this p1 p2)))
(cl-defmethod jm_saveWithBatik_2 ((this ImagePersistanceUtil) l_file l_bufferedImage)
  (let (l_batikPNGImageWriter l_fileOutputStream)
    (cl-block jreturn
        (setf l_batikPNGImageWriter (PNGImageWriter.jnew_0))
        (setf l_fileOutputStream (AbFileOutputStream.jm_createFromAbFile_1 l_file))
        (unwind-protect (progn
            (jm_writeImage_2 l_batikPNGImageWriter l_bufferedImage l_fileOutputStream))
            (progn
            (jm_flush_0 l_fileOutputStream)
            (jm_close_1 (StreamUtil.jm_getInstance_0) l_fileOutputStream)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Wrote Image: " (jm_getAbsolutePath_0 l_file)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE)))))

    
(JR.defmethod jm_saveWithImageIO_2 ((this ImagePersistanceUtil) l_filePath l_bufferedImage)
  (JR.overload (list
    (list (lambda ( l_filePath l_bufferedImage) 
  (let ()
    (cl-block jreturn
        (jm_saveWithImageIO_2 this (File.jnew_1 l_filePath) l_bufferedImage)))) (list "S" "L:BufferedImage"))
    (list (lambda ( l_file l_bufferedImage) 
  (let (l_writer l_ios l_iter l_iwp)
    (cl-block jreturn
        (setf l_writer nil)
        (setf l_ios nil)
        (unwind-protect (condition-case jcaught (progn
            (setf l_iter (ImageIO.jm_getImageWritersByFormatName_1 "jpeg"))
            (if (not (jm_hasNext_0 l_iter))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Unable to save image to jpeg file type." this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
                (cl-return-from jreturn)))
            (setf l_writer (jm_next_0 l_iter))
            (setf l_ios (ImageIO.jm_createImageOutputStream_1 l_file))
            (jm_setOutput_1 l_writer l_ios)
            (setf l_iwp (jm_getDefaultWriteParam_0 l_writer))
            (jm_setCompressionMode_1 l_iwp (ImageWriteParam.jstatic_MODE_EXPLICIT))
            (jm_setCompressionQuality_1 l_iwp 0.95)
            (jm_write_3 l_writer nil (IIOImage.jnew_3 l_bufferedImage nil nil) l_iwp)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Wrote Image: " (jm_getAbsolutePath_0 l_file)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (condition-case jcaught (progn
                (if (not (null l_ios))
                    (progn
                    (jm_flush_0 l_ios)
                    (condition-case jcaught (progn
                        (if (not (null l_ios))
                            (progn
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_ios) l_ios (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CLOSE))
                            (jm_close_0 l_ios)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) l_ios (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CLOSE) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
                (if (not (null l_writer))
                    (progn
                    (jm_dispose_0 l_writer)))) (error (cond
 ((JR.catchMatches jcaught (quote (IOException ))) (let ((l_e2 (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE) l_e2))) (t (signal (car jcaught) (cdr jcaught))))))))))) (list "L:File" "L:BufferedImage"))) l_filePath l_bufferedImage))

    

(JR.classPackage "ImagePersistanceUtil" "org.allbinary.media.image")

