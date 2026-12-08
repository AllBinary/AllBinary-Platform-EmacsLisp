;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(defclass PolygonRasterizer (JObject)
  ())

(defvar PolygonRasterizer.jcell_instance :jnone)
(defun PolygonRasterizer.jstatic_instance ()
  (when (eq PolygonRasterizer.jcell_instance :jnone) (setq PolygonRasterizer.jcell_instance nil) (setq PolygonRasterizer.jcell_instance (PolygonRasterizer.jnew_0)))
  PolygonRasterizer.jcell_instance)
(defun PolygonRasterizer.jset_instance (value) (setq PolygonRasterizer.jcell_instance value))
(gv-define-simple-setter PolygonRasterizer.jstatic_instance PolygonRasterizer.jset_instance)

(defun PolygonRasterizer.jnew_0 ()
  (let ((this (make-instance 'PolygonRasterizer)))
    (PolygonRasterizer.jinit_0 this)
    this))

(defun PolygonRasterizer.jinit_0 (this)
  this)

    
(defun PolygonRasterizer.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PolygonRasterizer.jstatic_instance)))))

    
(unless (fboundp 'jm_getPixelBuffer_6) (cl-defgeneric jm_getPixelBuffer_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_getPixelBuffer_6 ((this PolygonRasterizer) l_svgPath l_pathX l_pathY l_pixelBuffer l_width l_height)
  (let (l_pointCount l_i)
    (cl-block jreturn
        (setf l_pointCount (PathParser.jm_parsePath_4 l_svgPath l_pathX l_pathY (length l_pathX)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i (length l_pixelBuffer))
                (cl-block jcontinue
            (setf (aref l_pixelBuffer l_i) (JR.i32 #xFFFFFFFF)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (jm_fillPolygon_7 (PolygonRasterizer.jm_getInstance_0) l_pathX l_pathY l_pointCount l_pixelBuffer l_width l_height (JR.i32 #xFFFF00FF))
        (cl-return-from jreturn l_pixelBuffer))))

    
(unless (fboundp 'jm_fillPolygon_7) (cl-defgeneric jm_fillPolygon_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_fillPolygon_7 ((this PolygonRasterizer) l_polyX l_polyY l_numPoints l_buffer l_width l_height l_colorRGB)
  (let (l_fixedPoint l_x l_y l_minY l_maxY l_i l_scanlineX l_intersectCount l_next l_x1 l_y1 l_x2 l_y2 l_interX l_temp l_j l_startX l_endX l_rowOffset l_pixelX l_scanY)
    (cl-block jreturn
        (if (< l_numPoints 3)
            (progn
            (cl-return-from jreturn)))
        (setf l_fixedPoint (FixedPoint.jm_getInstance_0))
        (setf l_x (JR.tagArray "I" (JR.newArray 0 l_numPoints)))
        (setf l_y (JR.tagArray "I" (JR.newArray 0 l_numPoints)))
        (setf l_minY l_height)
        (setf l_maxY 0)
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_numPoints)
                (cl-block jcontinue
            (setf (aref l_x l_i) (jm_toInt_1 l_fixedPoint (aref l_polyX l_i)))
            (setf (aref l_y l_i) (jm_toInt_1 l_fixedPoint (aref l_polyY l_i)))
            (if (< (aref l_y l_i) l_minY)
                (progn
                (setf l_minY (aref l_y l_i))))
            (if (> (aref l_y l_i) l_maxY)
                (progn
                (setf l_maxY (aref l_y l_i)))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (if (< l_minY 0)
            (progn
            (setf l_minY 0)))
        (if (>= l_maxY l_height)
            (progn
            (setf l_maxY (JR.i32 (- l_height 1)))))
        (setf l_scanlineX (JR.tagArray "I" (JR.newArray 0 l_numPoints)))
        (progn
            (setf l_scanY l_minY)
            (cl-block jbreak (while (<= l_scanY l_maxY)
                (cl-block jcontinue
            (setf l_intersectCount 0)
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_numPoints)
                    (cl-block jcontinue
                (setf l_next (JR.rem (JR.i32 (+ l_i 1)) l_numPoints))
                (setf l_x1 (aref l_x l_i))
                (setf l_y1 (aref l_y l_i))
                (setf l_x2 (aref l_x l_next))
                (setf l_y2 (aref l_y l_next))
                (if (or (and (< l_y1 l_scanY) (>= l_y2 l_scanY)) (and (< l_y2 l_scanY) (>= l_y1 l_scanY)))
                    (progn
                    (if (/= l_y2 l_y1)
                        (progn
                        (setf l_interX (JR.i32 (+ l_x1 (JR.idiv (JR.i32 (* (JR.i32 (- l_scanY l_y1)) (JR.i32 (- l_x2 l_x1)))) (JR.i32 (- l_y2 l_y1))))))
                        (setf (aref l_scanlineX (prog1 l_intersectCount (setf l_intersectCount (JR.i32 (+ l_intersectCount 1))))) l_interX))))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i (JR.i32 (- l_intersectCount 1)))
                    (cl-block jcontinue
                (progn
                    (setf l_j (JR.i32 (+ l_i 1)))
                    (cl-block jbreak (while (< l_j l_intersectCount)
                        (cl-block jcontinue
                    (if (> (aref l_scanlineX l_i) (aref l_scanlineX l_j))
                        (progn
                        (setf l_temp (aref l_scanlineX l_i))
                        (setf (aref l_scanlineX l_i) (aref l_scanlineX l_j))
                        (setf (aref l_scanlineX l_j) l_temp))))
                        (setf l_j (JR.i32 (+ l_j 1)))))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_intersectCount)
                    (cl-block jcontinue
                (if (>= (JR.i32 (+ l_i 1)) l_intersectCount)
                    (progn
                    (cl-return-from jbreak)))
                (setf l_startX (aref l_scanlineX l_i))
                (setf l_endX (aref l_scanlineX (JR.i32 (+ l_i 1))))
                (if (< l_startX 0)
                    (progn
                    (setf l_startX 0)))
                (if (>= l_endX l_width)
                    (progn
                    (setf l_endX (JR.i32 (- l_width 1)))))
                (setf l_rowOffset (JR.i32 (* l_scanY l_width)))
                (progn
                    (setf l_pixelX l_startX)
                    (cl-block jbreak (while (<= l_pixelX l_endX)
                        (cl-block jcontinue
                    (setf (aref l_buffer (JR.i32 (+ l_rowOffset l_pixelX))) l_colorRGB))
                        (setf l_pixelX (JR.i32 (+ l_pixelX 1)))))))
                    (setf l_i (JR.i32 (+ l_i 2)))))))
                (setf l_scanY (JR.i32 (+ l_scanY 1)))))))))

    
(unless (fboundp 'jm_main_1) (cl-defgeneric jm_main_1 (this p1)))
(cl-defmethod jm_main_1 ((this PolygonRasterizer) l_args)
  (let (l_width l_height l_pathX l_pathY l_pixelBuffer l_svgPath)
    (cl-block jreturn
        (setf l_width 100)
        (setf l_height 100)
        (setf l_pathX (JR.tagArray "I" (JR.newArray 0 200)))
        (setf l_pathY (JR.tagArray "I" (JR.newArray 0 200)))
        (setf l_pixelBuffer (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* l_width l_height)))))
        (setf l_svgPath "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
        (jm_getPixelBuffer_6 (PolygonRasterizer.jm_getInstance_0) l_svgPath l_pathX l_pathY l_pixelBuffer l_width l_height))))


(JR.classPackage "PolygonRasterizer" "org.allbinary.animation")

