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
;;;; package org.allbinary.emulator.device

;TTF
(defclass TrueTypeFontUtil (TrueTypeFontUtilBase)
  ((f_logUtil :initform nil)
   (f_preResourceImageUtil :initform nil)
   (f_realFontSize :initform 0)
   (f_fontImage :initform nil)))

(defvar TrueTypeFontUtil.jcell_instance :jnone)
(defun TrueTypeFontUtil.jstatic_instance ()
  (when (eq TrueTypeFontUtil.jcell_instance :jnone) (setq TrueTypeFontUtil.jcell_instance nil) (setq TrueTypeFontUtil.jcell_instance (TrueTypeFontUtil.jnew_0)))
  TrueTypeFontUtil.jcell_instance)
(defun TrueTypeFontUtil.jset_instance (value) (setq TrueTypeFontUtil.jcell_instance value))
(gv-define-simple-setter TrueTypeFontUtil.jstatic_instance TrueTypeFontUtil.jset_instance)

    
(defun TrueTypeFontUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrueTypeFontUtil.jstatic_instance)))))

    
(defun TrueTypeFontUtil.jnew_0 ()
  (let ((this (make-instance 'TrueTypeFontUtil)))
    (TrueTypeFontUtil.jinit_0 this)
    this))

(defun TrueTypeFontUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TrueTypeFontUtilBase" 1 this 1)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_preResourceImageUtil) (PreResourceImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_realFontSize) 18)
    (setf (slot-value this 'f_fontImage) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE)) nil)))
  this)

    
(unless (fboundp 'jm_saveFontAtlasAsFile_0) (cl-defgeneric jm_saveFontAtlasAsFile_0 (this)))
(cl-defmethod jm_saveFontAtlasAsFile_0 ((this TrueTypeFontUtil))
  (let (l_commonStrings l_file l_path l_fos l_bitmap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (setf l_file (jm_getFilesDir_0 (jm_getContext_0 (ResourceUtil.jm_getInstance_0))))
            (setf l_path (JR.concat (JR.str (jm_getAbsolutePath_0 l_file)) (slot-value (CanvasStrings.jm_getInstance_0) 'f_FONT_ATLAS)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_path this (slot-value l_commonStrings 'f_CONSTRUCTOR))
            (setf l_fos (FileOutputStream.jnew_1 l_path))
            (setf l_bitmap (jm_getBitmap_0 (jm_getImage_0 (slot-value (JR.lexicalField this 'f_fontImage) 'f_openGLBitmap))))
            (jm_compress_3 l_bitmap (slot-value (Bitmap.jstatic_CompressFormat) 'f_PNG) 100 l_fos)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_EXCEPTION) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getFontBitmapGL_4) (cl-defgeneric jm_getFontBitmapGL_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getFontBitmapGL_4 ((this TrueTypeFontUtil) l_gl l_filename l_cellSize l_basicColor)
  (let (l_cellsPerRow2 l_cellsPerRow3 l_cellsPerRow4 l_cellsPerRow5 l_cellsPerRow6 l_cellsPerRow7 l_typeface l_textureSize l_bitmap l_canvas l_paint l_biggestHeight l_bounds l_x l_y l_index l_image)
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_fontImage) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
            (progn
            (setf l_cellsPerRow2 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 2)))
            (setf l_cellsPerRow3 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 3)))
            (setf l_cellsPerRow4 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 4)))
            (setf l_cellsPerRow5 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 5)))
            (setf l_cellsPerRow6 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 6)))
            (setf l_cellsPerRow7 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 7)))
            (setf l_typeface (Typeface.jstatic_DEFAULT))
            (setf l_textureSize (jm_getAsTextureSize_1 this (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) l_cellSize))))
            (setf l_bitmap (Bitmap.jm_createBitmap_3 l_textureSize l_textureSize (slot-value (Bitmap.jstatic_Config) 'f_ARGB_8888)))
            (setf l_canvas (Canvas.jnew_1 l_bitmap))
            (setf l_paint (Paint.jnew_0))
            (jm_setTypeface_1 l_paint l_typeface)
            (jm_setTextSize_1 l_paint (float (JR.lexicalField this 'f_realFontSize)))
            (jm_setAlpha_1 l_paint (JR.i32 (slot-value l_basicColor 'f_alpha)))
            (jm_setColor_1 l_paint (jm_intValue_0 l_basicColor))
            (setf l_biggestHeight 0)
            (setf l_bounds (Rect.jnew_0))
            (setf l_x 0)
            (setf l_y 0)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_size))
                    (cl-block jcontinue
                (setf (aref (JR.lexicalField this 'f_characterArray) 0) (jm_charAt_1 (JR.lexicalField this 'f_pattern) l_index))
                (jm_getTextBounds_4 l_paint (JR.lexicalField this 'f_characterArray) 0 1 l_bounds)
                (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (slot-value l_bounds 'f_right))
                (if (> (JR.i32 (- (slot-value l_bounds 'f_bottom) (slot-value l_bounds 'f_top))) l_biggestHeight)
                    (progn
                    (setf l_biggestHeight (JR.i32 (- (slot-value l_bounds 'f_bottom) (slot-value l_bounds 'f_top))))))
                (setf l_x (JR.i32 (* (JR.rem l_index (JR.lexicalField this 'f_CELLS_PER_ROW)) l_cellSize)))
                (setf l_x (JR.i32 (+ l_x (ash l_cellSize (- (logand 1 31))))))
                (setf l_x (JR.i32 (- l_x (ash (aref (JR.lexicalField this 'f__characterWidth) l_index) (- (logand 1 31))))))
                (setf l_y 0)
                (if (>= l_index (JR.lexicalField this 'f_CELLS_PER_ROW))
                    (progn
                    (setf l_y (JR.i32 (+ l_y l_cellSize)))))
                (if (>= l_index l_cellsPerRow2)
                    (progn
                    (setf l_y (JR.i32 (+ l_y l_cellSize)))))
                (if (>= l_index l_cellsPerRow3)
                    (progn
                    (setf l_y (JR.i32 (+ l_y l_cellSize)))))
                (if (>= l_index l_cellsPerRow4)
                    (progn
                    (setf l_y (JR.i32 (+ l_y l_cellSize)))))
                (if (>= l_index l_cellsPerRow5)
                    (progn
                    (setf l_y (JR.i32 (+ l_y l_cellSize)))))
                (if (>= l_index l_cellsPerRow6)
                    (progn
                    (setf l_y (JR.i32 (+ l_y l_cellSize)))))
                (if (>= l_index l_cellsPerRow7)
                    (progn
                    (setf l_y (JR.i32 (+ l_y l_cellSize)))))
                (setf l_y (JR.i32 (+ l_y l_cellSize)))
                (setf l_y (JR.i32 (- l_y (ash l_cellSize (- (logand 2 31))))))
                (jm_drawText_6 l_canvas (JR.lexicalField this 'f_characterArray) 0 1 (- (float l_x) 3.0) (- (float l_y) 6.0) l_paint))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_save_0 l_canvas)
            (setf l_image (AndroidImmutableImage.jm_create_1 l_bitmap))
            (setf (JR.lexicalField this 'f_fontImage) (jm_encapsulate_1 (JR.lexicalField this 'f_preResourceImageUtil) l_image))
            (cl-return-from jreturn (JR.lexicalField this 'f_fontImage)))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_fontImage)))))))

    
(unless (fboundp 'jm_getFontWidths_2) (cl-defgeneric jm_getFontWidths_2 (this p1 p2)))
(cl-defmethod jm_getFontWidths_2 ((this TrueTypeFontUtil) l_filename l_fontSize)
  (let (l_typeface l_paint l_bounds l_index)
    (cl-block jreturn
        (setf l_typeface (Typeface.jstatic_DEFAULT))
        (setf l_paint (Paint.jnew_0))
        (jm_setTypeface_1 l_paint l_typeface)
        (jm_setTextSize_1 l_paint (float l_fontSize))
        (jm_setARGB_4 l_paint 255 255 255 255)
        (setf l_bounds (Rect.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_size))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_characterArray) 0) (jm_charAt_1 (JR.lexicalField this 'f_pattern) l_index))
            (jm_getTextBounds_4 l_paint (JR.lexicalField this 'f_characterArray) 0 1 l_bounds)
            (if (< l_index (JR.lexicalField this 'f_lastCapIndex))
                (progn
                (if (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?1)
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (+ (slot-value l_bounds 'f_right) 3))))
                    (if (or (or (or (or (or (or (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?J) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?V)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?2)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?9)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?I)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?N)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?U))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (+ (slot-value l_bounds 'f_right) 1))))
                    (if (or (or (or (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?4) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?C)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?E)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?O))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (slot-value l_bounds 'f_right) 2))))
                    (if (or (or (or (or (or (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?B) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?D)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?G)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?H)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?T)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?W))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (slot-value l_bounds 'f_right) 3))))
                    (if (or (or (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?A) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?Q)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?R))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (slot-value l_bounds 'f_right) 5))))
                    (if (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?M)
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (slot-value l_bounds 'f_right) 6))))
                    (if (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?m)
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (slot-value l_bounds 'f_right) 8))))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (slot-value l_bounds 'f_right)))))))))))
                (progn
                (if (eq (aref (JR.lexicalField this 'f_characterArray) 0) 32)
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (+ (slot-value l_bounds 'f_right) 10))))
                    (if (or (or (or (or (or (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?l) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?i)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?j)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?\.)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?\!)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?\|))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (+ (slot-value l_bounds 'f_right) 6))))
                    (if (or (or (or (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?f) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?t)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?u)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?v))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (+ (slot-value l_bounds 'f_right) 1))))
                    (if (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?r)
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (+ (slot-value l_bounds 'f_right) 2))))
                    (if (or (or (or (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?a) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?b)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?g)) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?u))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (slot-value l_bounds 'f_right) 1))))
                    (if (or (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?o) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?e))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (slot-value l_bounds 'f_right) 2))))
                    (if (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?m)
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (slot-value l_bounds 'f_right) 7))))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (slot-value l_bounds 'f_right)))))))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (aref (JR.lexicalField this 'f__characterWidth) 0) (JR.i32 (- (ash l_fontSize (- (logand 1 31))) 2)))
        (cl-return-from jreturn (JR.lexicalField this 'f__characterWidth)))))
(JR.inheritStatics "TrueTypeFontUtil" "TrueTypeFontUtilBase")


(JR.classPackage "TrueTypeFontUtil" "org.allbinary.emulator.device")

