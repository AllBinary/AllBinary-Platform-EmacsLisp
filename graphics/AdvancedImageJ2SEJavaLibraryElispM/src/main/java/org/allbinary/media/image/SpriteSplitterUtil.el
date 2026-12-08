;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass SpriteSplitterUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonSeps :initform nil)
   (f_commonStrings :initform nil)
   (f_ANIMATIONS_LABELS :initform nil)
   (f_DIRECTIONAL_ANIMATIONS :initform nil)
   (f_HORIZONTAL_ANIMATIONS :initform nil)
   (f_HORIZONTAL_SPRITE :initform nil)
   (f_ROW_NAME :initform nil)
   (f__ROW :initform nil)))

(defvar SpriteSplitterUtil.jcell_instance :jnone)
(defun SpriteSplitterUtil.jstatic_instance ()
  (when (eq SpriteSplitterUtil.jcell_instance :jnone) (setq SpriteSplitterUtil.jcell_instance nil) (setq SpriteSplitterUtil.jcell_instance (SpriteSplitterUtil.jnew_0)))
  SpriteSplitterUtil.jcell_instance)
(defun SpriteSplitterUtil.jset_instance (value) (setq SpriteSplitterUtil.jcell_instance value))
(gv-define-simple-setter SpriteSplitterUtil.jstatic_instance SpriteSplitterUtil.jset_instance)

(defun SpriteSplitterUtil.jnew_0 ()
  (let ((this (make-instance 'SpriteSplitterUtil)))
    (SpriteSplitterUtil.jinit_0 this)
    this))

(defun SpriteSplitterUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_ANIMATIONS_LABELS) (vector "Row Total:" "Column Total:" "Column Total:" "Row Total:" "Column Total:" "Row Total:"))
    (setf (slot-value this 'f_DIRECTIONAL_ANIMATIONS) "Directional DLRU")
    (setf (slot-value this 'f_HORIZONTAL_ANIMATIONS) "Horizontal Animations")
    (setf (slot-value this 'f_HORIZONTAL_SPRITE) "Horizontal A=R=Y F=C=X")
    (setf (slot-value this 'f_ROW_NAME) (vector "idle" "walk" "attack" "defeat"))
    (setf (slot-value this 'f__ROW) "_row")
  this)

    
(defun SpriteSplitterUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SpriteSplitterUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_process_9) (cl-defgeneric jm_process_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_process_9 ((this SpriteSplitterUtil) l_imageProcessorInput l_totalFrames l_totalAnimations l_widthReduction l_heightReduction l_increaseWidth l_increaseHeight l_spriteType l_visitor)
  (let (l_bufferedImage l_generatedBufferedImageArray l_bufferedImageArray l_totalFrames2 l_cellHeight l_cellWidth l_columns l_rows l_nameEnding l_x l_y l_index3 l_index2 l_imageUnifierProperties l_imageUnifierCell l_tempBufferedImageArray l_generatedBufferedImage l_imageUtil l_index)
    (cl-block jreturn
        (setf l_bufferedImage nil)
        (setf l_generatedBufferedImageArray nil)
        (setf l_bufferedImageArray (jm_getBufferedImageArray_0 l_imageProcessorInput))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_bufferedImageArray))
                (cl-block jcontinue
            (setf l_bufferedImage (aref l_bufferedImageArray l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_spriteType this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (if (eq l_spriteType (JR.lexicalField this 'f_HORIZONTAL_SPRITE))
                (progn
                (setf l_cellHeight (JR.idiv (jm_getHeight_0 l_bufferedImage) l_totalAnimations))
                (setf l_cellWidth (JR.idiv (jm_getWidth_0 l_bufferedImage) l_totalFrames))
                (setf l_columns l_totalFrames)
                (setf l_rows l_totalAnimations)
                (setf l_generatedBufferedImageArray (JR.newArray nil l_rows l_columns))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Processing Individual Cells columns: " (JR.str l_columns)) " rows: ") (JR.str l_rows)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Processing Individual Cells cellHeight: " (JR.str l_cellHeight)) " cellWidth: ") (JR.str l_cellWidth)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (setf l_imageUtil (ImageUtil.jm_getInstance_0))
                (setf l_nameEnding nil)
                (setf l_x 0)
                (setf l_y 0)
                (progn
                    (setf l_index2 0)
                    (cl-block jbreak (while (< l_index2 l_rows)
                        (cl-block jcontinue
                    (setf l_y (JR.i32 (* l_cellHeight l_index2)))
                    (progn
                        (setf l_index3 0)
                        (cl-block jbreak (while (< l_index3 l_columns)
                            (cl-block jcontinue
                        (setf l_x (JR.i32 (* l_cellWidth l_index3)))
                        (setf (aref (aref l_generatedBufferedImageArray l_index2) l_index3) (jm_getSubimage_4 l_bufferedImage (JR.i32 (+ l_x l_widthReduction)) (JR.i32 (+ l_y l_heightReduction)) (JR.i32 (- l_cellWidth (JR.i32 (* l_widthReduction 2)))) (JR.i32 (- l_cellHeight (JR.i32 (* l_heightReduction 2))))))
                        (if (or (/= l_increaseWidth 0) (/= l_increaseHeight 0))
                            (progn
                            (setf (aref (aref l_generatedBufferedImageArray l_index2) l_index3) (jm_createBufferedImageAllowTranslate_5 l_imageUtil (aref (aref l_generatedBufferedImageArray l_index2) l_index3) (JR.i32 (+ l_cellWidth l_increaseWidth)) (JR.i32 (+ l_cellHeight l_increaseHeight)) nil t))))
                        (setf l_nameEnding (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (StringMaker.jnew_0) l_index2) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE)) l_index3)))
                        (jm_visit_3 l_visitor (aref (aref l_generatedBufferedImageArray l_index2) l_index3) l_nameEnding l_index))
                            (setf l_index3 (JR.i32 (+ l_index3 1)))))))
                        (setf l_index2 (JR.i32 (+ l_index2 1))))))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Processing Rows from Cells" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (setf l_imageUnifierProperties (ImageUnifierProperties.jnew_0))
                (jm_setRows_1 l_imageUnifierProperties (JR.str 1))
                (jm_setColumns_1 l_imageUnifierProperties (JR.str l_columns))
                (setf l_imageUnifierCell (ImageUnifierCell.jnew_2 (JR.str (JR.i32 (- l_cellWidth (JR.i32 (* 2 l_widthReduction))))) (JR.str (JR.i32 (- l_cellHeight (JR.i32 (* 2 l_heightReduction)))))))
                (jm_setImageUnifierCell_1 l_imageUnifierProperties l_imageUnifierCell)
                (progn
                    (setf l_index2 0)
                    (cl-block jbreak (while (< l_index2 l_rows)
                        (cl-block jcontinue
                    (setf l_y (JR.i32 (* l_cellHeight l_index2)))
                    (setf l_tempBufferedImageArray (JR.newArray nil l_columns))
                    (progn
                        (setf l_index3 0)
                        (cl-block jbreak (while (< l_index3 l_columns)
                            (cl-block jcontinue
                        (setf (aref l_tempBufferedImageArray l_index3) (aref (aref l_generatedBufferedImageArray l_index2) l_index3))
                        (setf l_nameEnding (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (StringMaker.jnew_0) l_index2) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE)) 1) (JR.lexicalField this 'f__ROW)))))
                            (setf l_index3 (JR.i32 (+ l_index3 1))))))
                    (setf l_generatedBufferedImage (jm_getImage_2 (ImageUnifierUtil.jm_getInstance_0) l_tempBufferedImageArray l_imageUnifierProperties))
                    (jm_visit_3 l_visitor l_generatedBufferedImage l_nameEnding l_index))
                        (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (if (eq l_spriteType (JR.lexicalField this 'f_HORIZONTAL_ANIMATIONS))
                (progn
                nil)
                (if (eq l_spriteType (JR.lexicalField this 'f_DIRECTIONAL_ANIMATIONS))
                (progn
                (setf l_totalFrames2 4)
                (setf l_cellHeight (JR.idiv (jm_getHeight_0 l_bufferedImage) l_totalFrames2))
                (setf l_cellWidth (JR.idiv (jm_getWidth_0 l_bufferedImage) l_totalAnimations))
                (setf l_columns l_totalAnimations)
                (setf l_rows l_totalFrames2)
                (setf l_generatedBufferedImageArray (JR.newArray nil l_rows l_columns))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Processing Individual Cells for each Direction" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (setf l_nameEnding nil)
                (setf l_x 0)
                (setf l_y 0)
                (progn
                    (setf l_index2 0)
                    (cl-block jbreak (while (< l_index2 l_rows)
                        (cl-block jcontinue
                    (setf l_y (JR.i32 (* l_cellHeight l_index2)))
                    (progn
                        (setf l_index3 0)
                        (cl-block jbreak (while (< l_index3 l_columns)
                            (cl-block jcontinue
                        (setf l_x (JR.i32 (* l_cellWidth l_index3)))
                        (setf (aref (aref l_generatedBufferedImageArray l_index2) l_index3) (jm_getSubimage_4 l_bufferedImage (JR.i32 (+ l_x l_widthReduction)) (JR.i32 (+ l_y l_heightReduction)) (JR.i32 (- l_cellWidth (JR.i32 (* l_widthReduction 2)))) (JR.i32 (- l_cellHeight (JR.i32 (* l_heightReduction 2))))))
                        (if (or (/= l_increaseWidth 0) (/= l_increaseHeight 0))
                            (progn
                            (setf (aref (aref l_generatedBufferedImageArray l_index2) l_index3) (jm_createBufferedImageAllowTranslate_5 (ImageUtil.jm_getInstance_0) (aref (aref l_generatedBufferedImageArray l_index2) l_index3) (JR.i32 (+ l_cellWidth l_increaseWidth)) (JR.i32 (+ l_cellHeight l_increaseHeight)) nil t))))
                        (setf l_nameEnding (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (aref (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DIRECTION_NAME) l_index2)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE)) l_index3)))
                        (jm_visit_3 l_visitor (aref (aref l_generatedBufferedImageArray l_index2) l_index3) l_nameEnding l_index))
                            (setf l_index3 (JR.i32 (+ l_index3 1)))))))
                        (setf l_index2 (JR.i32 (+ l_index2 1))))))
                (setf l_imageUnifierProperties (ImageUnifierProperties.jnew_0))
                (jm_setRows_1 l_imageUnifierProperties (JR.str 1))
                (jm_setColumns_1 l_imageUnifierProperties (JR.str l_columns))
                (setf l_imageUnifierCell (ImageUnifierCell.jnew_2 (JR.i32 (+ (JR.str (JR.i32 (- l_cellWidth (JR.i32 (* 2 l_widthReduction))))) l_increaseWidth)) (JR.str (JR.i32 (+ (JR.i32 (- l_cellHeight (JR.i32 (* 2 l_heightReduction)))) l_increaseHeight)))))
                (jm_setImageUnifierCell_1 l_imageUnifierProperties l_imageUnifierCell)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Processing Rows from Cells for each Direction" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                (progn
                    (setf l_index2 0)
                    (cl-block jbreak (while (< l_index2 l_rows)
                        (cl-block jcontinue
                    (setf l_y (JR.i32 (* l_cellHeight l_index2)))
                    (setf l_tempBufferedImageArray (JR.newArray nil l_columns))
                    (progn
                        (setf l_index3 0)
                        (cl-block jbreak (while (< l_index3 l_columns)
                            (cl-block jcontinue
                        (setf (aref l_tempBufferedImageArray l_index3) (aref (aref l_generatedBufferedImageArray l_index2) l_index3))
                        (setf l_nameEnding (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (aref (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DIRECTION_NAME) l_index2)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE)) 1) (JR.lexicalField this 'f__ROW)))))
                            (setf l_index3 (JR.i32 (+ l_index3 1))))))
                    (setf l_generatedBufferedImage (jm_getImage_2 (ImageUnifierUtil.jm_getInstance_0) l_tempBufferedImageArray l_imageUnifierProperties))
                    (jm_visit_3 l_visitor l_generatedBufferedImage l_nameEnding l_index))
                        (setf l_index2 (JR.i32 (+ l_index2 1)))))))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "SpriteSplitterUtil" "org.allbinary.media.image")

